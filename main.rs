use std::sync::Mutex;

use actix_web::{
    App, HttpResponse, HttpServer, get,
    web::{self, Data},
};
use serde::{Deserialize, Serialize};

mod client;
mod routes;
#[derive(Debug, Serialize, Deserialize, Clone)]
pub struct User {
    pub name: String,
    pub id: u32,
}
pub struct AppState {
    app_name: String,
    pub users: Mutex<Vec<User>>,
}

#[actix_web::main]
async fn main() -> std::io::Result<()> {
    let mut arguments = std::env::args();
    let first_value = arguments.nth(1).expect("should not be empty");

    if first_value == "client" {
        client::client().await.unwrap();
    } else {
        let state = Data::new(AppState {
            app_name: "Chat App".into(),
            users: Mutex::new(Vec::new()),
        });
        HttpServer::new(move || {
            App::new()
                .app_data(state.clone())
                .service(web::scope("").configure(routes::routes))
        })
        .bind("127.0.0.1:8080")
        .expect("Unable to bind port")
        .run()
        .await?;
    }

    Ok(())
}
