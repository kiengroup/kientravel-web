import React from "react";
import NavbarStyle2 from "@/components/Layouts/Navbar/NavbarStyle2";
import PageBanner from "@/components/Common/PageBanner";
import CaseStudyCard from "@/components/CaseStudy/CaseStudyCard";
import TestimonialStyle2 from "@/components/Common/TestimonialStyle2";
import OurExpertise from "@/components/About/OurExpertise";
import Cta from '@/components/Common/Cta';
import Footer from "@/components/Layouts/Footer/Footer";

export default function CaseStudy() {
  return (
    <>
      <NavbarStyle2 />

      <PageBanner title="Case Study" homeText="Home" homeUrl="/" />

       <CaseStudyCard />

       <TestimonialStyle2 />

       <OurExpertise />

       <Cta />

      <Footer />
    </>
  );
}
