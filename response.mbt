///|
pub(all) struct MemoryData {
  id : String
  content : String
  user_id : String?
  agent_id : String?
  run_id : String?
  metadata : Json?
  created_at : String?
  updated_at : String?
}

///|
pub impl ToJson for MemoryData with fn to_json(self) {
  let m : Map[String, Json] = {}
  m["id"] = @json.to_json(self.id)
  m["content"] = @json.to_json(self.content)
  json_set_opt(m, "user_id", self.user_id)
  json_set_opt(m, "agent_id", self.agent_id)
  json_set_opt(m, "run_id", self.run_id)
  json_set_opt(m, "metadata", self.metadata)
  json_set_opt(m, "created_at", self.created_at)
  json_set_opt(m, "updated_at", self.updated_at)
  Json::object(m)
}

///|
pub impl @json.FromJson for MemoryData with fn from_json(json, path) {
  let obj = json_as_object(json, path, "MemoryData")
  {
    id: json_require_string(obj, "id", path),
    content: json_require_string(obj, "content", path),
    user_id: json_opt_string(obj, "user_id"),
    agent_id: json_opt_string(obj, "agent_id"),
    run_id: json_opt_string(obj, "run_id"),
    metadata: json_opt_json(obj, "metadata"),
    created_at: json_opt_string(obj, "created_at"),
    updated_at: json_opt_string(obj, "updated_at"),
  }
}

///|
pub(all) struct MemoryList {
  memories : Array[MemoryData]
  total : Int32
  limit : Int32
  offset : Int32
}

///|
pub impl ToJson for MemoryList with fn to_json(self) {
  let m : Map[String, Json] = {}
  m["memories"] = @json.to_json(self.memories)
  m["total"] = @json.to_json(self.total)
  m["limit"] = @json.to_json(self.limit)
  m["offset"] = @json.to_json(self.offset)
  Json::object(m)
}

///|
pub impl @json.FromJson for MemoryList with fn from_json(json, path) {
  let obj = json_as_object(json, path, "MemoryList")
  {
    memories: json_require_array(obj, "memories", path),
    total: json_require_int(obj, "total", path),
    limit: json_require_int(obj, "limit", path),
    offset: json_require_int(obj, "offset", path),
  }
}

///|
pub(all) struct SearchResult {
  memory_id : String
  content : String
  score : Double?
  metadata : Json?
}

///|
pub impl ToJson for SearchResult with fn to_json(self) {
  let m : Map[String, Json] = {}
  m["memory_id"] = @json.to_json(self.memory_id)
  m["content"] = @json.to_json(self.content)
  json_set_opt(m, "score", self.score)
  json_set_opt(m, "metadata", self.metadata)
  Json::object(m)
}

///|
pub impl @json.FromJson for SearchResult with fn from_json(json, path) {
  let obj = json_as_object(json, path, "SearchResult")
  {
    memory_id: json_require_string(obj, "memory_id", path),
    content: json_require_string(obj, "content", path),
    score: json_opt_double(obj, "score"),
    metadata: json_opt_json(obj, "metadata"),
  }
}

///|
pub(all) struct SearchResponse {
  results : Array[SearchResult]
  total : Int32
  query : String
}

///|
pub impl ToJson for SearchResponse with fn to_json(self) {
  let m : Map[String, Json] = {}
  m["results"] = @json.to_json(self.results)
  m["total"] = @json.to_json(self.total)
  m["query"] = @json.to_json(self.query)
  Json::object(m)
}

///|
pub impl @json.FromJson for SearchResponse with fn from_json(json, path) {
  let obj = json_as_object(json, path, "SearchResponse")
  {
    results: json_require_array(obj, "results", path),
    total: json_require_int(obj, "total", path),
    query: json_require_string(obj, "query", path),
  }
}

///|
pub(all) struct UserProfile {
  user_id : String
  profile_content : String?
  topics : Json?
  updated_at : String?
}

///|
pub impl ToJson for UserProfile with fn to_json(self) {
  let m : Map[String, Json] = {}
  m["user_id"] = @json.to_json(self.user_id)
  json_set_opt(m, "profile_content", self.profile_content)
  json_set_opt(m, "topics", self.topics)
  json_set_opt(m, "updated_at", self.updated_at)
  Json::object(m)
}

///|
pub impl @json.FromJson for UserProfile with fn from_json(json, path) {
  let obj = json_as_object(json, path, "UserProfile")
  {
    user_id: json_require_string(obj, "user_id", path),
    profile_content: json_opt_string(obj, "profile_content"),
    topics: json_opt_json(obj, "topics"),
    updated_at: json_opt_string(obj, "updated_at"),
  }
}

///|
/// Result of `share_agent_memories`.
#derive(Debug)
pub(all) struct AgentShareResult {
  shared_count : Int32
  source_agent_id : String
  target_agent_id : String
}

///|
pub impl ToJson for AgentShareResult with fn to_json(self) {
  Json::object({
    "shared_count": @json.to_json(self.shared_count),
    "source_agent_id": @json.to_json(self.source_agent_id),
    "target_agent_id": @json.to_json(self.target_agent_id),
  })
}

///|
pub impl @json.FromJson for AgentShareResult with fn from_json(json, path) {
  let obj = json_as_object(json, path, "AgentShareResult")
  {
    shared_count: json_require_int(obj, "shared_count", path),
    source_agent_id: json_require_string(obj, "source_agent_id", path),
    target_agent_id: json_require_string(obj, "target_agent_id", path),
  }
}

///|
#derive(Debug)
pub(all) struct HealthStatus {
  status : String
}

///|
pub impl ToJson for HealthStatus with fn to_json(self) {
  Json::object({ "status": @json.to_json(self.status) })
}

///|
pub impl @json.FromJson for HealthStatus with fn from_json(json, path) {
  let obj = json_as_object(json, path, "HealthStatus")
  { status: json_require_string(obj, "status", path), }
}

///|
pub(all) struct SystemStatus {
  version : String
  status : String
  storage_type : String?
  llm_provider : String?
  uptime_seconds : Double?
  dependencies : Json?
  started_at : String?
}

///|
pub impl ToJson for SystemStatus with fn to_json(self) {
  let m : Map[String, Json] = {}
  m["version"] = @json.to_json(self.version)
  m["status"] = @json.to_json(self.status)
  json_set_opt(m, "storage_type", self.storage_type)
  json_set_opt(m, "llm_provider", self.llm_provider)
  json_set_opt(m, "uptime_seconds", self.uptime_seconds)
  json_set_opt(m, "dependencies", self.dependencies)
  json_set_opt(m, "started_at", self.started_at)
  Json::object(m)
}

///|
pub impl @json.FromJson for SystemStatus with fn from_json(json, path) {
  let obj = json_as_object(json, path, "SystemStatus")
  {
    version: json_require_string(obj, "version", path),
    status: json_require_string(obj, "status", path),
    storage_type: json_opt_string(obj, "storage_type"),
    llm_provider: json_opt_string(obj, "llm_provider"),
    uptime_seconds: json_opt_double(obj, "uptime_seconds"),
    dependencies: json_opt_json(obj, "dependencies"),
    started_at: json_opt_string(obj, "started_at"),
  }
}

///|
pub(all) struct QualityMetrics {
  total_memories : Int32
  low_quality_count : Int32
  low_quality_ratio : Double
  quality_criteria : Json?
}

///|
pub impl ToJson for QualityMetrics with fn to_json(self) {
  let m : Map[String, Json] = {}
  m["total_memories"] = @json.to_json(self.total_memories)
  m["low_quality_count"] = @json.to_json(self.low_quality_count)
  m["low_quality_ratio"] = @json.to_json(self.low_quality_ratio)
  json_set_opt(m, "quality_criteria", self.quality_criteria)
  Json::object(m)
}

///|
pub impl @json.FromJson for QualityMetrics with fn from_json(json, path) {
  let obj = json_as_object(json, path, "QualityMetrics")
  {
    total_memories: json_require_int(obj, "total_memories", path),
    low_quality_count: json_require_int(obj, "low_quality_count", path),
    low_quality_ratio: json_require_double(obj, "low_quality_ratio", path),
    quality_criteria: json_opt_json(obj, "quality_criteria"),
  }
}

///|
#derive(Debug)
pub(all) struct DeletedMemory {
  memory_id : String
}

///|
pub impl ToJson for DeletedMemory with fn to_json(self) {
  Json::object({ "memory_id": @json.to_json(self.memory_id) })
}

///|
pub impl @json.FromJson for DeletedMemory with fn from_json(json, path) {
  let obj = json_as_object(json, path, "DeletedMemory")
  { memory_id: json_require_string(obj, "memory_id", path), }
}

///|
/// Result of `delete_user_memories`. The server returns a count of what was
/// deleted along with the user_id for traceability.
#derive(Debug)
pub(all) struct UserMemoryDeleteResult {
  user_id : String
  deleted_count : Int32
  failed_count : Int32
  total : Int32
}

///|
pub impl ToJson for UserMemoryDeleteResult with fn to_json(self) {
  Json::object({
    "user_id": @json.to_json(self.user_id),
    "deleted_count": @json.to_json(self.deleted_count),
    "failed_count": @json.to_json(self.failed_count),
    "total": @json.to_json(self.total),
  })
}

///|
pub impl @json.FromJson for UserMemoryDeleteResult with fn from_json(json, path) {
  let obj = json_as_object(json, path, "UserMemoryDeleteResult")
  {
    user_id: json_require_string(obj, "user_id", path),
    deleted_count: json_require_int(obj, "deleted_count", path),
    failed_count: json_require_int(obj, "failed_count", path),
    total: json_require_int(obj, "total", path),
  }
}

///|
/// Result of `delete_all_memories`. `filters` echoes the subset of
/// `user_id` / `agent_id` / `run_id` that was passed.
#derive(Debug)
pub(all) struct SystemDeleteResult {
  deleted : Bool
  filters : SystemDeleteFilters
}

///|
pub impl ToJson for SystemDeleteResult with fn to_json(self) {
  Json::object({
    "deleted": @json.to_json(self.deleted),
    "filters": @json.to_json(self.filters),
  })
}

///|
pub impl @json.FromJson for SystemDeleteResult with fn from_json(json, path) {
  let obj = json_as_object(json, path, "SystemDeleteResult")
  let filters_json = match obj.get("filters") {
    Some(v) => v
    None => Json::object({})
  }
  {
    deleted: match obj.get("deleted") {
      Some(True) => true
      Some(False) => false
      _ =>
        raise @json.JsonDecodeError((path.add_key("deleted"), "expected bool"))
    },
    filters: @json.from_json(filters_json, path=path.add_key("filters")),
  }
}

///|
#derive(Debug)
pub(all) struct SystemDeleteFilters {
  user_id : String?
  agent_id : String?
  run_id : String?
}

///|
pub impl ToJson for SystemDeleteFilters with fn to_json(self) {
  let m : Map[String, Json] = {}
  json_set_opt(m, "user_id", self.user_id)
  json_set_opt(m, "agent_id", self.agent_id)
  json_set_opt(m, "run_id", self.run_id)
  Json::object(m)
}

///|
pub impl @json.FromJson for SystemDeleteFilters with fn from_json(json, path) {
  let obj = json_as_object(json, path, "SystemDeleteFilters")
  {
    user_id: json_opt_string(obj, "user_id"),
    agent_id: json_opt_string(obj, "agent_id"),
    run_id: json_opt_string(obj, "run_id"),
  }
}

///|
/// Result of `batch_delete_memories`. `deleted` and `failed` are kept as raw
/// Json because their element shapes (int memory IDs, failure records) depend
/// on server encoding.
pub(all) struct BatchDeleteResult {
  deleted : Json
  failed : Json?
  total : Int32
  deleted_count : Int32
  failed_count : Int32
}

///|
pub impl ToJson for BatchDeleteResult with fn to_json(self) {
  let m : Map[String, Json] = {}
  m["deleted"] = self.deleted
  json_set_opt(m, "failed", self.failed)
  m["total"] = @json.to_json(self.total)
  m["deleted_count"] = @json.to_json(self.deleted_count)
  m["failed_count"] = @json.to_json(self.failed_count)
  Json::object(m)
}

///|
pub impl @json.FromJson for BatchDeleteResult with fn from_json(json, path) {
  let obj = json_as_object(json, path, "BatchDeleteResult")
  let deleted = match obj.get("deleted") {
    Some(v) => v
    None => Json::array([])
  }
  {
    deleted,
    failed: json_opt_json(obj, "failed"),
    total: json_require_int(obj, "total", path),
    deleted_count: json_require_int(obj, "deleted_count", path),
    failed_count: json_require_int(obj, "failed_count", path),
  }
}
