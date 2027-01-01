///|
/// Semantic search for memories via POST.
pub async fn Client::search(
  self : Client,
  query~ : String,
  user_id? : String,
  agent_id? : String,
  run_id? : String,
  filters? : Json,
  limit? : Int32,
) -> SearchResponse raise PowerMemError {
  let body = json_obj([
    ("query", Some(@json.to_json(query))),
    ("user_id", user_id.map(fn(s) { @json.to_json(s) })),
    ("agent_id", agent_id.map(fn(s) { @json.to_json(s) })),
    ("run_id", run_id.map(fn(s) { @json.to_json(s) })),
    ("filters", filters),
    ("limit", limit.map(fn(n) { @json.to_json(n) })),
  ])
  let json = self.do_json_request(Post, "/memories/search", [], Some(body))
  parse_response(json)
}

///|
/// Search memories via GET query parameters.
pub async fn Client::search_get(
  self : Client,
  query~ : String,
  user_id? : String,
  agent_id? : String,
  run_id? : String,
  limit? : Int32,
) -> SearchResponse raise PowerMemError {
  let params : Array[(String, String)] = [("query", query)]
  add_param(params, "user_id", user_id)
  add_param(params, "agent_id", agent_id)
  add_param(params, "run_id", run_id)
  add_int_param(params, "limit", limit)
  let json = self.do_json_request(Get, "/memories/search", params, None)
  parse_response(json)
}
