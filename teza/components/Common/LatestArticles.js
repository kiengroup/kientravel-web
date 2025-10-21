import React from "react";
import Link from "next/link";
import axios from "axios";
import baseApiUrl from "@/utils/baseApiUrl";

const LatestArticles = () => {
  const [blogs, setBlogs] = React.useState();
  React.useEffect(() => {
    const getBlogs = async () => {
      const response = await axios.get(`${baseApiUrl}/api/blogs?populate=*`);
      setBlogs(response.data);
      // console.log(response.data);
    };
    getBlogs();
  }, []);
  return (
    <>
      <div className="blog-area">
        <div className="container">
          <div className="section-title">
            <span>Read Our Latest Articles</span>
            <h2>Latest From Our Blog Post For Business Technology</h2>
          </div>

          {blogs && (
            <div className="row justify-content-center">
              {blogs.data.slice(0, 3).map((blog) => (
                <div className="col-lg-4 col-md-6" key={blog.id}>
                  <div className="single-blog-card">
                    <div className="blog-image">
                      <Link href={`/blogs/${blog.attributes.slug}`}>
                        <img
                          src={blog.attributes.image.data.attributes.url}
                          alt={
                            blog.attributes.image.data.attributes
                              .alternativeText
                          }
                        />
                      </Link>
                    </div>
                    <div className="blog-content">
                      <span>
                        By <Link href="#">{blog.attributes.author}</Link>
                      </span>
                      <h3>
                        <Link href={`/blogs/${blog.attributes.slug}`}>
                          {blog.attributes.title}
                        </Link>
                      </h3>
                      <ul className="entry-meta">
                        <li>
                          <i className="ri-calendar-line"></i>{" "}
                          {blog.attributes.date}
                        </li>
                        <li>
                          <i className="ri-price-tag-3-line"></i>{" "}
                          <Link href="#">{blog.attributes.category}</Link>
                        </li>
                      </ul>
                    </div>
                  </div>
                </div>
              ))}
            </div>
          )}

          <div className="view-more-btn">
            <Link href="/blog" className="default-btn">
              View More
            </Link>
          </div>
        </div>
      </div>
    </>
  );
};

export default LatestArticles;
