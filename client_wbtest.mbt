///|
test "build_request_target no query" {
  let (origin, path) = build_request_target(
    "http://localhost:8000",
    "/memories",
    [],
  )
  inspect(origin, content="http://localhost:8000")
  inspect(path, content="/api/v1/memories")
}

///|
test "build_request_target with query" {
  let (origin, path) = build_request_target(
    "http://example.com:9000",
    "/memories",
    [("limit", "10"), ("user_id", "u1")],
  )
  inspect(origin, content="http://example.com:9000")
  inspect(path, content="/api/v1/memories?limit=10&user_id=u1")
}

///|
test "build_request_target percent-encodes special characters" {
  let (_, path) = build_request_target("http://localhost:8000", "/search", [
    ("query", "hello world & more"),
  ])
  // UrlSearchParams encodes space as '+' and '&' as %26
  inspect(path, content="/api/v1/search?query=hello+world+%26+more")
}

///|
test "build_request_target rejects invalid base_url" {
  let result = Ok(build_request_target("not a url", "/x", [])) catch {
    e => Err(e)
  }
  guard result is Err(_) else { fail("expected error for invalid base_url") }
}

///|
test "json_obj skips None entries" {
  let obj = json_obj([
    ("content", Some(@json.to_json("hello"))),
    ("user_id", None),
    ("count", Some(@json.to_json(42))),
  ])
  inspect(obj.stringify(), content="{\"content\":\"hello\",\"count\":42}")
}

///|
test "add_param with Some and None" {
  let params : Array[(String, String)] = []
  add_param(params, "a", Some("val"))
  add_param(params, "b", None)
  add_int_param(params, "c", Some(5))
  add_int_param(params, "d", None)
  inspect(params.length(), content="2")
  assert_eq(params[0], ("a", "val"))
  @debug.debug_inspect(params[1], content="(\"c\", \"5\")")
}

///|
test "extract_response_data with data envelope" {
  let body =
    #|{"success": true, "data": {"id": "123"}, "message": "ok"}
  let json = @json.parse(body)
  let data = extract_response_data(json)
  inspect(data.stringify(), content="{\"id\":\"123\"}")
}

///|
test "extract_response_data without envelope" {
  let body =
    #|{"id": "456", "content": "hello"}
  let json = @json.parse(body)
  let data = extract_response_data(json)
  inspect(data.stringify(), content="{\"id\":\"456\",\"content\":\"hello\"}")
}

///|
test "extract_response_data api error" {
  let body =
    #|{"success": false, "message": "Not found"}
  let json = @json.parse(body)
  let result = Ok(extract_response_data(json)) catch { e => Err(e) }
  guard result is Err(_) else { fail("expected error") }
}

///|
test "parse MemoryData from json" {
  let body =
    #|{"id": "100", "content": "test memory", "user_id": "u1", "created_at": "2024-01-01"}
  let json = @json.parse(body)
  let mem : MemoryData = parse_response(json)
  inspect(mem.id, content="100")
  inspect(mem.content, content="test memory")
  @debug.debug_inspect(mem.user_id, content="Some(\"u1\")")
  @debug.debug_inspect(mem.agent_id, content="None")
}

///|
test "parse MemoryList from json" {
  let body =
    #|{"memories": [{"id": "1", "content": "a"}, {"id": "2", "content": "b"}], "total": 2, "limit": 10, "offset": 0}
  let json = @json.parse(body)
  let list : MemoryList = parse_response(json)
  inspect(list.total, content="2")
  inspect(list.memories.length(), content="2")
  inspect(list.memories[0].id, content="1")
}

///|
test "build_default_headers without api_key" {
  let h = build_default_headers(None)
  @debug.debug_inspect(
    h.get("content-type"),
    content="Some(\"application/json\")",
  )
  @debug.debug_inspect(h.get("x-api-key"), content="None")
}

///|
test "build_default_headers with api_key" {
  let h = build_default_headers(Some("test-key"))
  @debug.debug_inspect(
    h.get("content-type"),
    content="Some(\"application/json\")",
  )
  @debug.debug_inspect(h.get("x-api-key"), content="Some(\"test-key\")")
}

///|
test "Client construction" {
  let client = Client::new(base_url="http://example.com:9000", api_key="key123")
  inspect(client.base_url, content="http://example.com:9000")
  @debug.debug_inspect(client.api_key, content="Some(\"key123\")")
  let default_client = Client::new()
  inspect(default_client.base_url, content="http://localhost:8000")
  @debug.debug_inspect(default_client.api_key, content="None")
}
