import React from "react";
import Link from "next/link";

const BlogSidebar = () => {
  return (
    <>
      <aside className="widget-area">
        <div className="widget widget_search">
          <form className="search-form">
            <input
              type="search"
              className="search-field"
              placeholder="Search..."
            />
            <button type="submit">
              <i className="ri-search-line"></i>
            </button>
          </form>
        </div>

        <div className="widget widget_posts_thumb">
          <h3 className="widget-title">Popular Posts</h3>

          <article className="item">
            <Link href="/blog-details" className="thumb">
              <span className="fullimage cover bg1" role="img"></span>
            </Link>
            <div className="info">
              <h4 className="title usmall">
                <Link href="/blog-details">
                  Contactless Payments’ Time Has Come
                </Link>
              </h4>
              <span>October 14, 2022</span>
            </div>
          </article>

          <article className="item">
            <Link href="/blog-details" className="thumb">
              <span className="fullimage cover bg2" role="img"></span>
            </Link>
            <div className="info">
              <h4 className="title usmall">
                <Link href="/blog-details">
                  An Incredibly Easy Method That Works For All
                </Link>
              </h4>
              <span>October 14, 2022</span>
            </div>
          </article>

          <article className="item">
            <Link href="/blog-details" className="thumb">
              <span className="fullimage cover bg3" role="img"></span>
            </Link>
            <div className="info">
              <h4 className="title usmall">
                <Link href="/blog-details">
                  Ways To Immediately Start Selling Products
                </Link>
              </h4>
              <span>October 14, 2022</span>
            </div>
          </article>
        </div>

        <div className="widget widget_explore_topics">
          <h3 className="widget-title">Explore Topics</h3>

          <ul className="topics-list">
            <li>
              <div className="d-flex justify-content-between align-items-center">
                <Link href="/categories">
                  <i className="ri-arrow-right-s-line"></i> Agency
                </Link>
                <span>
                  <Link href="#">(08)</Link>
                </span>
              </div>
            </li>
            <li>
              <div className="d-flex justify-content-between align-items-center">
                <Link href="/categories">
                  <i className="ri-arrow-right-s-line"></i> Business
                </Link>
                <span>
                  <Link href="#">(12)</Link>
                </span>
              </div>
            </li>
            <li>
              <div className="d-flex justify-content-between align-items-center">
                <Link href="/categories">
                  <i className="ri-arrow-right-s-line"></i> Consulting
                </Link>
                <span>
                  <Link href="#">(03)</Link>
                </span>
              </div>
            </li>
            <li>
              <div className="d-flex justify-content-between align-items-center">
                <Link href="/categories">
                  <i className="ri-arrow-right-s-line"></i> Creative Agency
                </Link>
                <span>
                  <Link href="#">(26)</Link>
                </span>
              </div>
            </li>
            <li>
              <div className="d-flex justify-content-between align-items-center">
                <Link href="/categories">
                  <i className="ri-arrow-right-s-line"></i> UI/UX Design
                </Link>
                <span>
                  <Link href="#">(02)</Link>
                </span>
              </div>
            </li>
          </ul>
        </div>

        <div className="widget widget_tag">
          <h3 className="widget-title">Tag Clouds</h3>

          <ul className="tag-list">
            <li>
              <Link href="/tags">Commercial</Link>
            </li>
            <li>
              <Link href="/tags">Creative Agency</Link>
            </li>
            <li>
              <Link href="/tags">Marketing</Link>
            </li>
            <li>
              <Link href="/tags">Business</Link>
            </li>
            <li>
              <Link href="/tags">Design</Link>
            </li>
          </ul>
        </div>
      </aside>
    </>
  );
};

export default BlogSidebar;
