use inquire::{Select, Text};
use reqwest::Client;

use crate::User;

const BASE_URL: &'static str = "http://localhost:8080/api";

pub async fn login(client: Client) -> Result<(), Box<dyn std::error::Error>> {
    let name = Text::new("what is your registered name?").prompt()?;
    let body = serde_json::json!({"name": name}).to_string();
    let response = client
        .post(format!("{BASE_URL}/users/login"))
        .header("Content-Type", "application/json")
        .body(body)
        .send()
        .await?
        .text()
        .await?;
    let response = serde_json::from_str::<User>(&response)?;
    println!("{response:?}");
    Ok(())
}

pub async fn signin(client: Client) -> Result<(), Box<dyn std::error::Error>> {
    todo!("implement the signin function, similar to the login");
}
pub async fn client() -> Result<(), Box<dyn std::error::Error>> {
    let request = Client::new();
    println!("Welcome to our chat app");

    let choice = Select::new(
        "What do you want to do? Login or Sign up? ",
        vec!["login", "signup"],
    )
    .prompt()?;
    match choice {
        "login" => {
            login(request).await?;
        }
        "signin" => signin(request).await?,
        _ => (),
    }
    Ok(())
}
