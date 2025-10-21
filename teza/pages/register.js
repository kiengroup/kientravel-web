import React from "react";
import NavbarStyle2 from "@/components/Layouts/Navbar/NavbarStyle2";
import PageBanner from "@/components/Common/PageBanner";
import RegisterForm from "@/components/Authentication/RegisterForm";
import Footer from "@/components/Layouts/Footer/Footer";

export default function Register() {
  return (
    <>
      <NavbarStyle2 />

      <PageBanner title="Register" homeText="Home" homeUrl="/" />

      <RegisterForm />

      <Footer />
    </>
  );
}
