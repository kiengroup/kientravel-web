import React from "react";
import NavbarStyle2 from "@/components/Layouts/Navbar/NavbarStyle2";
import PageBanner from "@/components/Common/PageBanner";
import BlogWithRightSidebar from "@/components/Blog/BlogWithRightSidebar";
import Footer from "@/components/Layouts/Footer/Footer";

export default function Blog() {
  return (
    <>
      <NavbarStyle2 />

      <PageBanner title="Blog" homeText="Home" homeUrl="/" />

      <BlogWithRightSidebar />

      <Footer />
    </>
  );
}
