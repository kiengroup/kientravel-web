import React from "react";
import NavbarStyle2 from "@/components/Layouts/Navbar/NavbarStyle2";
import PageBanner from "@/components/Common/PageBanner";
import BlogWithRightSidebar from "@/components/Blog/BlogWithRightSidebar";
import Footer from "@/components/Layouts/Footer/Footer";

const Tags = () => {
  return (
    <>
      <NavbarStyle2 />

      <PageBanner title="Tags" homeText="Home" homeUrl="/" />

      <BlogWithRightSidebar />

      <Footer />
    </>
  );
};

export default Tags;
