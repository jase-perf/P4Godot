@tool
extends Node

## Downloads Perforce's `p4` for this computer and puts it in the user's own
## application data folder: no administrator password, no terminal, no change
## to PATH. Knows nothing about the plugin; p4godot_core.gd asks the user
## first, shows the progress and runs the result.
##
## The download is checked against the SHA256SUMS file Perforce publishes
## beside it, and on macOS also against Perforce's code signature. Nothing is
## left behind unless both pass.

## The release to install. Folder names change between releases (Intel Macs
## moved from bin.macosx1015x86_64 to bin.macosx12x86_64 in 26.2), so check
## every row of platform_for() on the server before changing this.
const RELEASE := "r26.2"
const BASE_URL := "https://ftp.perforce.com/perforce/" + RELEASE
## Perforce Software, Inc.'s Apple developer team.
const APPLE_TEAM := "PYYFSY54S7"
## Give up when nothing has arrived for this long.
const STALL_MSEC := 30000

## An unfinished download older than this belongs to no running editor.
const STALE_PART_SEC := 3600

const CANCELLED := "cancelled"

## Where to download from and install to. Only the self-tests change them.
var base_url: String = BASE_URL
var install_path: String = default_path()
## For a progress bar; `total` is 0 until the server has said.
var received: int = 0
var total: int = 0

var _cancelled: bool = false
var _request: HTTPRequest
var _part: String = "" # the unfinished download, while there is one


## The plugin was turned off, or the editor closed, mid-download.
func _exit_tree() -> void:
	_cancelled = true
	if _request != null:
		_request.cancel_request()
	_drop_part()


func _drop_part() -> void:
	if not _part.is_empty() and FileAccess.file_exists(_part):
		DirAccess.remove_absolute(_part)
	_part = ""


## {folder, file}: where Perforce keeps p4 for this kind of computer, or {} if
## it has none. An ARM Windows PC runs the x64 build.
static func platform_for(os_name: String, arch: String) -> Dictionary:
	match [os_name, arch]:
		["macOS", "arm64"]:
			return {"folder": "bin.macosx12arm64", "file": "p4"}
		["macOS", "x86_64"]:
			return {"folder": "bin.macosx12x86_64", "file": "p4"}
		["Windows", "x86_64"], ["Windows", "arm64"]:
			return {"folder": "bin.ntx64", "file": "p4.exe"}
		["Linux", "x86_64"]:
			return {"folder": "bin.linux26x86_64", "file": "p4"}
		["Linux", "arm64"]:
			return {"folder": "bin.linux26aarch64", "file": "p4"}
	return {}


static func this_platform() -> Dictionary:
	return platform_for(OS.get_name(), Engine.get_architecture_name())


## Where P4Godot keeps its own p4, shared by all of the user's projects.
static func default_path() -> String:
	var folder := OS.get_data_dir()
	if OS.get_name() == "Windows":
		# get_data_dir() is the roaming profile, which some networks copy
		# around at every login. A program belongs in the local one.
		var local := OS.get_environment("LOCALAPPDATA")
		if not local.is_empty():
			folder = local.replace("\\", "/")
	return folder.path_join("P4Godot").path_join(
			"p4.exe" if OS.get_name() == "Windows" else "p4")


## The checksum a SHA256SUMS file ("<hash> *<name>" per line) gives for `file`,
## or "" if it has no well-formed one.
static func checksum_in(sums: String, file: String) -> String:
	for raw_line in sums.split("\n"):
		var parts := raw_line.strip_edges().split(" ", false, 1)
		if parts.size() == 2 and parts[1].strip_edges().trim_prefix("*") == file \
				and parts[0].length() == 64 and parts[0].is_valid_hex_number():
			return parts[0].to_lower()
	return ""


func cancel() -> void:
	_cancelled = true


## Download, check and install. Returns "" when p4 is in place at
## install_path, CANCELLED, or a sentence saying what went wrong. Must be in
## the scene tree.
func run() -> String:
	var platform := this_platform()
	if platform.is_empty():
		return "Perforce has no p4 download for this kind of computer."
	var folder_url := base_url.path_join(platform.folder)
	var sums := await _fetch(folder_url.path_join("SHA256SUMS"), "")
	if not sums.error.is_empty():
		return sums.error
	var expected := checksum_in((sums.body as PackedByteArray).get_string_from_utf8(), platform.file)
	if expected.is_empty():
		return "Perforce's list of checksums has no entry for p4, so the download couldn't be checked."

	if DirAccess.make_dir_recursive_absolute(install_path.get_base_dir()) != OK:
		return "Couldn't create the folder %s." % install_path.get_base_dir()
	drop_stale_parts(install_path, STALE_PART_SEC)
	# Named by process, so two editors installing at once don't share a file.
	_part = "%s.%d.part" % [install_path, OS.get_process_id()]
	var got := await _fetch(folder_url.path_join(platform.file), _part)
	var error: String = got.error
	if error.is_empty():
		error = _check_and_place(_part, expected)
	_drop_part()
	return error


## Remove what a download left when Godot quit in the middle of it. (The
## editor writes "<name>.part-XXXXXX" until a file is closed.)
static func drop_stale_parts(path: String, older_than_sec: int) -> void:
	var folder := path.get_base_dir()
	for file in DirAccess.get_files_at(folder):
		var full := folder.path_join(file)
		if file.begins_with(path.get_file() + ".") and file.contains(".part") \
				and Time.get_unix_time_from_system() - FileAccess.get_modified_time(full) > older_than_sec:
			DirAccess.remove_absolute(full)


func _check_and_place(part: String, expected: String) -> String:
	if FileAccess.get_sha256(part) != expected:
		return "The download didn't match Perforce's checksum, so it was thrown away."
	if OS.get_name() == "macOS" and not signed_by_perforce(part):
		return "The download isn't signed by Perforce, so it was thrown away."
	if OS.get_name() != "Windows" and FileAccess.set_unix_permissions(part, 0x1ed) != OK: # rwxr-xr-x
		return "Couldn't mark the downloaded p4 as a program."
	# Windows won't rename over an existing file.
	if FileAccess.file_exists(install_path):
		DirAccess.remove_absolute(install_path)
	if DirAccess.rename_absolute(part, install_path) != OK:
		return "Couldn't save p4 to %s." % install_path
	return ""


## macOS only: whether the file has an intact signature from Perforce's
## developer account, by a certificate Apple issued.
static func signed_by_perforce(path: String, team: String = APPLE_TEAM) -> bool:
	# No quotes in the requirement: OS.execute goes through a shell on macOS.
	return OS.execute("/usr/bin/codesign", ["--verify", "--strict",
			"-R=anchor apple generic and certificate leaf[subject.OU] = " + team, path], [], true) == 0


## GET `url` into memory, or into `to_file` if given: {error, body}.
func _fetch(url: String, to_file: String) -> Dictionary:
	received = 0
	total = 0
	_request = HTTPRequest.new()
	# Not use_threads: its reads block, and cancelling waits for the thread, so
	# cancelling a stalled download froze the editor (measured, 4.8). Without
	# it one chunk is read per frame, so make the chunks big.
	_request.use_threads = false
	_request.download_chunk_size = 1048576
	_request.download_file = to_file
	# Perforce serves these directly. Following a redirect could leave https.
	_request.max_redirects = 0
	_use_editor_proxy(_request)
	add_child(_request)
	var answer: Array = [] # filled by the signal; an Array is shared with the lambda
	_request.request_completed.connect(
			func(result: int, code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
				answer.append_array([result, code, body]))
	var error := ""
	if _request.request(url) != OK:
		error = "Couldn't start the download."
	var last_bytes := 0
	var last_news := Time.get_ticks_msec()
	while error.is_empty() and answer.is_empty():
		if _cancelled:
			error = CANCELLED
			break
		await get_tree().process_frame
		if not is_inside_tree():
			return {"error": CANCELLED, "body": PackedByteArray()}
		received = _request.get_downloaded_bytes()
		total = maxi(_request.get_body_size(), 0)
		if received != last_bytes:
			last_bytes = received
			last_news = Time.get_ticks_msec()
		elif Time.get_ticks_msec() - last_news > STALL_MSEC:
			error = "The download from %s stopped responding." % _host_of(url)
	if _cancelled:
		error = CANCELLED
	if error.is_empty():
		if answer[0] == HTTPRequest.RESULT_DOWNLOAD_FILE_CANT_OPEN \
				or answer[0] == HTTPRequest.RESULT_DOWNLOAD_FILE_WRITE_ERROR:
			error = "Couldn't write to %s. Is the disk full?" % to_file.get_base_dir()
		elif answer[0] != HTTPRequest.RESULT_SUCCESS:
			error = "Couldn't download from %s. Check your internet connection." % _host_of(url)
		elif answer[1] != 200:
			error = "%s answered with error %d." % [_host_of(url), answer[1]]
	var body: PackedByteArray = answer[2] if error.is_empty() else PackedByteArray()
	_request.cancel_request() # closes the file, so it can be moved or deleted
	_request.queue_free()
	_request = null
	return {"error": error, "body": body}


static func _host_of(url: String) -> String:
	return url.get_slice("://", 1).get_slice("/", 0)


## The proxy set in Editor Settings > Network, which the Asset Store uses too.
static func _use_editor_proxy(request: HTTPRequest) -> void:
	var settings := EditorInterface.get_editor_settings()
	if not settings.has_setting("network/http_proxy/host"):
		return
	var host := String(settings.get_setting("network/http_proxy/host"))
	var port := int(settings.get_setting("network/http_proxy/port"))
	if not host.is_empty() and port > 0:
		request.set_http_proxy(host, port)
		request.set_https_proxy(host, port)
