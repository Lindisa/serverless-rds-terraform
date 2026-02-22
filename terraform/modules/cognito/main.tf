resource "aws_cognito_user_pool" "this" {
  name = "app-user-pool"
}

resource "aws_cognito_user_pool_client" "this" {
  name         = "app-client"
  user_pool_id = aws_cognito_user_pool.this.id
}
