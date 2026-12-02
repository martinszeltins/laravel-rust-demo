use laravel::prelude::*;
use laravel::view::View;
use crate::models::User;

pub async fn show() -> laravel::Result<View> {
    let users = User::all().await?;

    Ok(view("users", data! { users }))
}
