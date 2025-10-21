import React from "react";
import NavbarStyle2 from "@/components/Layouts/Navbar/NavbarStyle2";
import PageBanner from "@/components/Common/PageBanner";
import LoginForm from "@/components/Authentication/LoginForm";
import Footer from "@/components/Layouts/Footer/Footer";

export default function Login() {
  return (
    <>
      <NavbarStyle2 />

      <PageBanner title="Login" homeText="Home" homeUrl="/" />

      <LoginForm />

      <Footer />
    </>
  );
}
