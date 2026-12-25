use actix_web::{
    HttpResponse, get, post,
    web::{self, Json},
};

use crate::{AppState, User};
use serde::Deserialize;
pub fn routes(cfg: &mut web::ServiceConfig) {
    cfg.service(
        web::scope("/api").service(
            web::scope("/users")
                .service(create_user)
                .service(get_all_users)
                .service(login_user),
        ),
    );
}

#[derive(Debug, Deserialize)]
struct CreateUser {
    name: String,
}

#[derive(Debug, Deserialize)]
struct LoginUser {
    name: String,
}
#[post("/new")]
pub async fn create_user(data: web::Json<CreateUser>, state: web::Data<AppState>) -> Json<User> {
    let user_name = data.into_inner().name;
    let mut users = state.users.lock().unwrap();

    // TODO: prevent two users from using the same name or check the name before creating to make sure the name is unique
    let new_user = User {
        name: user_name,
        id: users.len() as u32,
    };
    users.push(new_user.clone());

    Json(new_user)
}

#[post("/login")]
pub async fn login_user(data: web::Json<LoginUser>, state: web::Data<AppState>) -> HttpResponse {
    let user_name = data.into_inner().name;
    let mut users = state.users.lock().unwrap();

    let user = users.iter().find(|&user| user.name == user_name);

    if user.is_none() {
        HttpResponse::Unauthorized().json(serde_json::json!({"message":"user not found"}))
    } else {
        HttpResponse::Ok().json(user.unwrap())
    }
}

#[get("/")]
async fn get_all_users(state: web::Data<AppState>) -> Json<Vec<User>> {
    let users = state.users.lock().unwrap();

    Json(users.to_vec())
}
