module.exports = ({ env }) => ({
  // ...
  upload: {
    config: {
      provider: "cloudinary",
      providerOptions: {
        cloud_name: process.env.CLOUDINARY_NAME, // Update here your cloud_name
        api_key: process.env.CLOUDINARY_KEY, // Update here your api_key
        api_secret: process.env.CLOUDINARY_SECRET, // Update here your api_secret
      },
      actionOptions: {
        upload: {},
        delete: {},
      },
    },
  },
  // ...
});
