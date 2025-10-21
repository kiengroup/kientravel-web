import React from "react";
import NavbarStyle2 from "@/components/Layouts/Navbar/NavbarStyle2";
import PageBanner from "@/components/Common/PageBanner";
import ForgotPasswordForm from "@/components/Authentication/ForgotPasswordForm";
import Footer from "@/components/Layouts/Footer/Footer";

export default function ForgotPassword() {
  return (
    <>
      <NavbarStyle2 />

      <PageBanner title="Forgot Password" homeText="Home" homeUrl="/" />

      <ForgotPasswordForm />

      <Footer />
    </>
  );
}
