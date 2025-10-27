import React from "react";
import Link from "next/link";
import axios from "axios";
import baseApiUrl from "@/utils/baseApiUrl";

const BlogSidebar = () => {
  const [tags, setTags] = React.useState();
  const [categories, setCategories] = React.useState();
  React.useEffect(() => {
    const getBlogs = async () => {
      const responseTags = await axios.get(`${baseApiUrl}/api/tags?populate=*`);
      setTags(responseTags.data);
      const responseCategories = await axios.get(`${baseApiUrl}/api/categories?populate=*`);
      setCategories(responseCategories.data);
    };
    getBlogs();
  }, []);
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

        {/* <div className="widget widget_posts_thumb">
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
        </div> */}


        {categories &&
          <div className="widget widget_explore_topics">
            <h3 className="widget-title">Explore Category</h3>
            <ul className="topics-list">
              {categories.data.map((category) => (
                <li key={category.id}>
                  <div className="d-flex justify-content-between align-items-center">
                    <Link href={`/tags`}>
                      <i className="ri-arrow-right-s-line"></i> {category.attributes.name}
                    </Link>
                  </div>
                </li>
              ))}
            </ul>
          </div>
        }

        {tags &&
          <div className="widget widget_tag">
            <h3 className="widget-title">Tag Clouds</h3>

            <ul className="tag-list">
              {tags.data.map((tag) => (
                <li key={tag.id}>
                  <Link href={`/tags`}>{tag.attributes.name}</Link>
                </li>
              ))}
            </ul>
          </div>
        }
      </aside>
    </>
  );
};

export default BlogSidebar;
