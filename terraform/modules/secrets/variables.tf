variable "db_username" {}

variable "db_password" {
	description = "Database password for the secret (optional)"
	type        = string
	default     = ""
}
