///|
/// List memories for a specific agent.
pub async fn Client::list_agent_memories(
  self : Client,
  agent_id~ : String,
  limit? : Int32,
  offset? : Int32,
) -> MemoryList raise PowerMemError {
  let params : Array[(String, String)] = []
  add_int_param(params, "limit", limit)
  add_int_param(params, "offset", offset)
  let json = self.do_json_request(
    Get,
    "/agents/\{agent_id}/memories",
    params,
    None,
  )
  parse_response(json)
}

///|
/// Create a new memory for a specific agent.
pub async fn Client::create_agent_memory(
  self : Client,
  agent_id~ : String,
  content~ : String,
  user_id? : String,
  run_id? : String,
) -> MemoryData raise PowerMemError {
  let body = json_obj([
    ("content", Some(@json.to_json(content))),
    ("user_id", user_id.map(fn(s) { @json.to_json(s) })),
    ("run_id", run_id.map(fn(s) { @json.to_json(s) })),
  ])
  let json = self.do_json_request(
    Post,
    "/agents/\{agent_id}/memories",
    [],
    Some(body),
  )
  parse_response(json)
}

///|
/// Share memories from one agent to another.
pub async fn Client::share_agent_memories(
  self : Client,
  agent_id~ : String,
  target_agent_id~ : String,
  memory_ids~ : Array[String],
) -> AgentShareResult raise PowerMemError {
  let body = json_obj([
    ("target_agent_id", Some(@json.to_json(target_agent_id))),
    ("memory_ids", Some(@json.to_json(memory_ids))),
  ])
  let json = self.do_json_request(
    Post,
    "/agents/\{agent_id}/memories/share",
    [],
    Some(body),
  )
  parse_response(json)
}

///|
/// Get shared memories for a specific agent.
pub async fn Client::get_shared_memories(
  self : Client,
  agent_id~ : String,
  limit? : Int32,
  offset? : Int32,
) -> MemoryList raise PowerMemError {
  let params : Array[(String, String)] = []
  add_int_param(params, "limit", limit)
  add_int_param(params, "offset", offset)
  let json = self.do_json_request(
    Get,
    "/agents/\{agent_id}/memories/share",
    params,
    None,
  )
  parse_response(json)
}
