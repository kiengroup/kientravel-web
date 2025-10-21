module.exports = ({ env }) => ({
  auth: {
    secret: env('ADMIN_JWT_SECRET', 'sdcsdcsdsdvsd346vdfsge65u'),
  },
  apiToken: {
    salt: env('API_TOKEN_SALT', 'sdcsdcsdsdvsd346vdfsge65u'),
  },
});
