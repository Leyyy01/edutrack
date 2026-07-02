import "./style.css";
import { supabase } from "./lib/supabase";

async function testConnection() {
  const { data, error } = await supabase.auth.getSession();

  console.log("Supabase Connected ✅");

  if (error) {
    console.error(error);
  } else {
    console.log(data);
  }
}

testConnection();

document.querySelector("#app").innerHTML = `
  <h1>EduTrack</h1>
  <p>Connecting to Supabase...</p>
`;