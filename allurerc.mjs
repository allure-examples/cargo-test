const reportName = process.env.ALLURE_REPORT_NAME ?? "Allure Cargo Test Example";
const output = process.env.ALLURE_REPORT_OUTPUT ?? "./site";
const historyPath = process.env.ALLURE_HISTORY_PATH;

export default {
  name: reportName,
  output,
  appendHistory: true,
  ...(historyPath ? { historyPath } : {}),
  plugins: {
    awesome: {
      options: {
        singleFile: true,
        reportLanguage: "en",
      },
    },
  },
};
