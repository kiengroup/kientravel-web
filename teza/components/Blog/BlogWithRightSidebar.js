import React from "react";
import Link from "next/link";
import BlogSidebar from "./BlogSidebar";
import axios from "axios";
import baseApiUrl from "@/utils/baseApiUrl";

const BlogWithRightSidebar = () => {
  const [blogs, setBlogs] = React.useState();
  React.useEffect(() => {
    const getBlogs = async () => {
      const responseBlogs = await axios.get(`${baseApiUrl}/api/blogs?populate=*`);
      setBlogs(responseBlogs.data);
    };
    getBlogs();
  }, []);
  return (
    <>
      <div className="blog-area ptb-100">
        <div className="container">
          <div className="row">
            <div className="col-lg-8 col-md-12">
              {blogs && (
                <div className="row justify-content-center">
                  {blogs.data.map((blog) => (
                    <div className="col-lg-6 col-md-6">
                      <div className="single-blog-card">
                        <div className="blog-image">
                          <Link href={`/blogs/${blog.attributes.slug}`}>
                            <img
                              src={blog.attributes.image.data.attributes.url}
                              alt={
                                blog.attributes.image.data.attributes
                                  .alternativeText
                              }
                            />      </Link>
                        </div>
                        <div className="blog-content with-padding">
                          {/* <span>
                        By <Link href="/author">Admin</Link>
                      </span> */}
                          <h3>
                            <Link href={`/blogs/${blog.attributes.slug}`}>
                              {blog.attributes.name}
                            </Link>
                          </h3>
                          <ul className="entry-meta">
                            <li>
                              <i className="ri-calendar-line"></i>{" "}
                              {blog.attributes.publishedAt}
                            </li>
                            {blog.attributes?.categories.data[0]?.attributes.name &&
                              <li>
                                <i className="ri-price-tag-3-line"></i>{" "}
                                <Link href="#">
                                  {blog.attributes?.categories.data[0]?.attributes.name}
                                </Link>
                              </li>
                            }
                          </ul>
                        </div>
                      </div>
                    </div>
                  ))}

                </div>
              )}

              <div className="pagination-area">
                <a href="#" className="prev page-numbers">
                  <i className="ri-arrow-left-s-line"></i>
                </a>
                <span className="page-numbers current" aria-current="page">
                  1
                </span>
                <a href="#" className="page-numbers">
                  2
                </a>
                <a href="#" className="page-numbers">
                  3
                </a>
                <a href="#" className="next page-numbers">
                  <i className="ri-arrow-right-s-line"></i>
                </a>
              </div>
            </div>

            <div className="col-lg-4 col-md-12">
              <BlogSidebar />
            </div>
          </div>
        </div>
      </div>
    </>
  );
};

export default BlogWithRightSidebar;
