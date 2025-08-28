!(function () {
  "use strict";
  function e(e, t, a, n) {
    const l = ((e.value - e.min) / (e.max - e.min)) * 100;
    var r = a ? "#004B8E" : "#f2f2f0";
    e.setAttribute("data-value", l),
      (e.style.background = `linear-gradient(to right, #FFA600 0%, #FFA600 ${l}%, ${
        r || "transparent"
      } ${l}%, ${r || "transparent"} 100%)`);
    var o = Number(e.value);
    (t.value = a ? o : o.toLocaleString("en-in")),
      (t.value = a || n ? o : o.toLocaleString("en-in"));
  }
  var t = {
    loanAmount: null,
    loanTenure: null,
    interestRate: null,
    emi: null,
    interestAmount: null,
    totalAmountPayable: null,
  };
  function a(t, a, n, l, r, o, i, u, c) {
    var m = document.getElementById("loan-amt-range"),
      s = document.getElementById("loan-amt-inp"),
      d = document.getElementById("tenure-range"),
      v = document.getElementById("tenure-inp"),
      p = document.getElementById("rate-range"),
      g = document.getElementById("rate-inp"),
      h = document.getElementById("principal-amt"),
      f = document.getElementById("interest-amt"),
      b = document.getElementById("total-amt"),
      y = document.getElementById("monthly-emi");
    if (
      (null != document.getElementById("emi-chart") &&
        null != document.getElementById("emi-chart")) ||
      (null != document.getElementById("emi-chart-calculator") &&
        null != document.getElementById("emi-chart-calculator"))
    )
      if (
        null != document.getElementById("emi-chart-calculator") ||
        null != document.getElementById("emi-chart-calculator")
      )
        var A = document.getElementById("emi-chart-calculator");
      else var I = document.getElementById("emi-chart").getContext("2d");
    else console.warn("No pie chart");
    var N,
      L,
      w = E(m.value, p.value, d.value),
      _ = {
        type: "doughnut",
        animation: { animateScale: !0, animateRotate: !0 },
        data: {
          labels: [],
          datasets: [
            {
              data: [Number(m.value), Number(w.interest)],
              backgroundColor: ["#FFC300", "#235B93"],
              borderWidth: 0,
            },
          ],
        },
        options: {
          animation: { duration: 1500 },
          aspectRatio: 1,
          responsive: !0,
          maintainAspectRatio: !1,
          legend: { display: !1 },
          cutoutPercentage: 78,
        },
      };
    function E(e, t, a) {
      var n = e,
        l = 12 * a,
        r = (c = t) / 100 / 12,
        o = Math.pow(1 + r, l),
        i = o / (o - 1),
        u =
          (Math.round(n * r * i),
          ((r * -n * Math.pow(1 + r, l)) / (1 - Math.pow(1 + r, l))).toFixed(
            4
          )),
        c = u * l - n,
        m = Number(n) + Number(c);
      if (!u || !c || !m)
        return { principal: Math.round(n), emi: 0, interest: 0, total: 0 };
      for (
        var s = Number(n),
          d = "",
          v = 0,
          p = 0,
          g = 0,
          h = 0,
          f = 0,
          b = 0,
          y =
            ((d =
              "<table><thead><tr><th>Year</th><th>Opening Balance</th><th>EMI*12</th><th>Interest paid yearly</th><th>Principal paid yearly</th><th>Closing Balance</th></thead><tbody>"),
            1);
        y <= l / 12;
        y++
      ) {
        for (var A = "", I = 1; I <= 12; I++) {
          var N = Number(((t * s) / 1200).toFixed(4)),
            L = Number((u - N).toFixed(4));
          (s = Number((s - L).toFixed(4))),
            (A = Number((Number(A) + N).toFixed(4)));
        }
        var w = (12 * u).toFixed(4),
          _ = A,
          E = (w - _).toFixed(4),
          k = (n - E).toFixed(4);
        (v = isNaN(n) ? 0 : Math.round(n).toLocaleString("en-IN")),
          (p = isNaN(w) ? 0 : Math.round(w).toLocaleString("en-IN")),
          (g = isNaN(_) ? 0 : Math.round(_).toLocaleString("en-IN")),
          (h = isNaN(E) ? 0 : Math.round(E).toLocaleString("en-IN")),
          (isNaN(k) || "-0" == (f = Math.round(k).toLocaleString("en-IN"))) &&
            (f = 0),
          (b =
            parseInt(g) > 0
              ? parseInt(b) + parseInt(g.replace(/,/g, ""))
              : parseInt(b) + 0),
          (d +=
            "<tr><td>" +
            y +
            "</td><td>" +
            v +
            "</td><td>" +
            p +
            "</td><td>" +
            g +
            "</td><td>" +
            h +
            "</td><td>" +
            f +
            "</td></tr>"),
          (n = k);
      }
      return (
        (d += "</tbody></table>"),
        {
          principal: Math.round(e),
          emi: Math.round(u),
          interest: Math.round(c),
          total: Math.round(m),
          detailDesc: d,
        }
      );
    }
    function k(e) {
      console.log('check');
      var t,
        a,
        n,
        l,
        r = E(m.value, p.value, d.value);
     
       
      (y.innerHTML =
        '<span class="text-super">₹</span>' + r.emi.toLocaleString("en-in")),
        (h.innerHTML =
          '<span class="text-super">₹</span>' +
          r.principal.toLocaleString("en-in")),
        (f.innerHTML =
          '<span class="text-super">₹</span>' +
          r.interest.toLocaleString("en-in")),
        b &&
          (b.innerHTML =
            '<span class="text-super">₹</span>' +
            r.total.toLocaleString("en-in")),
        (i.loanAmount = m.value),
        (i.loanTenure = d.value),
        (i.interestRate = p.value),
        (i.emi = r.emi),
        (i.interestAmount = r.interest),
        (i.totalAmountPayable = r.total),
        C || (window.currentChart && e)
          ? (function (e, t, a) {
              try {
                var n = [a, t];
                (_.data.datasets[0].data = n),
                  e.destroy(),
                  (e = new Chart(I, _)),
                  (window.currentChart = e);
              } catch (e) {
                console.warn("ChartJS Error", e);
              }
            })(
              C || window.currentChart,
              Number(r.interest),
              Number(m.value),
              Number(r.total)
            )
          : A &&
            e &&
            ((t = A),
            (a = Number(r.principal)),
            (n = Number(r.interest)),
            (l = {
                chart: {
                    type: "pie",
                    width: 194,
                    backgroundColor: "transparent",
                    events: {
                      load: function () {
                        var chart = this;
                  
                        // Static text (e.g., "You need to pay in")
                        chart.renderer.text(
                          'Monthly EMI ',  // Static text
                          chart.plotLeft + chart.plotWidth / 2,  // X position (centered horizontally)
                          chart.plotTop + chart.plotHeight / 2 - 10  // Y position (above the dynamic text)
                        )
                        .css({
                          color: '#000',
                          fontSize: '10px',
                       
                          textAlign: 'center',
                          pointerEvents: 'none',  // Prevent interaction
                          zIndex: 9999,  // Ensure the text is on top
                        })
                        .attr({
                          align: 'center',
                          class: 'static-text',  // Class for the static text
                        })
                        .add();
                  
                        // Dynamic value (e.g., based on user input)
                        var dynamicText = chart.renderer.text(
                         '₹ '+ r.emi.toLocaleString("en-in") ,  // Initial dynamic value
                          chart.plotLeft + chart.plotWidth / 2,  // Center horizontally
                          chart.plotTop + chart.plotHeight / 2 + 10  // Center vertically below the static text
                        )
                        .css({
                          color: '#000',
                          fontSize: '11px',
                          fontWeight: 'normal',
                          textAlign: 'center',
                          pointerEvents: 'none',  // Prevent interaction
                          zIndex: 9999,  // Ensure the text is on top
                        })
                        .attr({
                          align: 'center',
                          class: 'dynamic-text',  // Class for the dynamic text
                        })
                        .add();
                          // Save reference to the dynamic text for later updates
                        chart.dynamicText = dynamicText;
                      }
                    }
                  },
                  credits: { enabled: false },
                  title: { text: "" },
                  tooltip: { enabled: false },
                  plotOptions: {
                    pie: {
                      slicedOffset: 10,
                      startAngle: -80,
                      innerSize: '75%', // Doughnut chart
                      dataLabels: { enabled: false },
                      borderColor: null,
                      borderWidth: 0,
                      states: {
                        hover: { enabled: false },
                      }
                    },
                    series: { animation: false },
                  },
                  series: [
                    {
                      dataLabels: { enabled: false },
                      states: { hover: { enabled: false } },
                      name: "EMI",
                      data: [
                        {
                          name: "Principal Amount",
                          y: a,
                          color: "#FFC300",
                          sliced: !0,
                        },
                        {
                          name: "Interest Amount",
                          y: n,
                          color: "#235B93",
                         
                        },
                      ],
                    },
                  ],
              responsive: {
                rules: [
                  {
                    condition: {
                      callback: function () {
                        return window.innerWidth <= 480;
                      },
                    },
                    chartOptions: {
                      chart: { width: 185, height: 185 },
                      plotOptions: { pie: { slicedOffset: 8 } },
                    },
                  },
                  {
                    condition: {
                      callback: function () {
                        return window.innerWidth > 480;
                      },
                    },
                    chartOptions: {
                      chart: { width: 185, height: 185 },
                      plotOptions: { pie: { slicedOffset: 8 } },
                    },
                  },
                ],
              },
            }),
            Highcharts.chart(t, l));
      var o = document.querySelector(".amortization-table .table-rte");
      o && (o.innerHTML = r.detailDesc);
    }
    function S(t, m) {
      e(t, m),
        k(!0),
        t &&
          c &&
          t.addEventListener("input", function () {
            t.focus(), e(t, m, !1, !0);
          }),
        t &&
          c &&
          t.addEventListener("change", function () {
            e(t, m, !1, !1),
              k(!0),
              (u = {
                loanAmount: i.loanAmount,
                loanTenure: i.loanTenure,
                interestRate: i.interestRate,
                emi: i.emi,
                interestAmount: i.interestAmount,
                totalAmountPayable: i.totalAmountPayable,
              }),
              o(u, this, "range", a, n, l, r, "home_loan_emi_calculator");
          });
    }
    function B(t, m, s) {
      S(t, m),
        (function (e) {
          let t;
          e.addEventListener("focusin", function () {
            (t = e.value), (e.value = e.value.replaceAll(",", ""));
          }),
            e.addEventListener("focusout", function () {
              var t = Number(e.value.replaceAll(",", ""));
              e.value = t.toLocaleString("en-in");
            });
        })(m),
        m &&
          c &&
          m.addEventListener("input", function (a) {
            var n = t.getAttribute("min"),
              l = t.getAttribute("max");
            if (Number(a.target.value.replaceAll(",", "")) >= l) {
              (m.value = l), (t.value = m.value), e(t, m, !1, !0);
              var r = Number(a.target.value.replaceAll(",", ""));
              (m.value = r.toLocaleString("en-in")), k(!0);
            }
            if (/[^0-9\,]/.test(a.target.value) || /\,/.test(a.data)) {
              (m.value = n), (t.value = m.value), e(t, m, !1, !0);
              r = Number(a.target.value.replaceAll(",", ""));
              (m.value = r.toLocaleString("en-in")), k(!0);
            }
            if (!(Number(a.target.value.replaceAll(",", "")) < n)) {
              const a = m.selectionStart,
                n = m.selectionEnd;
              (t.value = m.value.replaceAll(",", "")),
                e(t, m, !1, !0),
                k(!0),
                m.setSelectionRange(a, n);
            }
          }),
        m &&
          c &&
          m.addEventListener("change", function (c) {
            (m.value = c.target.value.replaceAll(",", "")),
              (0 === c.target.value.length || /\.$/.test(c.target.value)) &&
                (m.value = t.getAttribute("min")),
              (t.value = m.value),
              e(t, m);
            var s = Number(c.target.value.replaceAll(",", ""));
            (m.value = s.toLocaleString("en-in")),
              k(!0),
              (u = {
                loanAmount: i.loanAmount,
                loanTenure: i.loanTenure,
                interestRate: i.interestRate,
                emi: i.emi,
                interestAmount: i.interestAmount,
                totalAmountPayable: i.totalAmountPayable,
              }),
              o(u, this, "input", a, n, l, r, "home_loan_emi_calculator");
          });
    }
    try {
      if (I) {
        var C = new Chart(I, _);
        window.currentChart = C;
      } else {
        C = "";
        window.currentChart = "";
      }
    } catch (e) {
      console.warn("ChartJS Error", e);
    }
    B(m, s),
      B(d, v),
      S((N = p), (L = g)),
      L &&
        c &&
        L.addEventListener("input", function (t) {
          var a = N.getAttribute("min");
          if (
            ((L.value = L.value.replaceAll(",", "")),
            /\.\.+|\^|\|/.test(t.target.value) ||
              /^\.|[^0-9|^\.]/.test(t.target.value) ||
              /^\d+\.{1}\d{1,2}\./.test(t.target.value))
          ) {
            (L.value = N.getAttribute("min")), (N.value = this.value), e(N, L);
            var n = Number(t.target.value.replaceAll(",", ""));
            return (L.value = n.toLocaleString("en-in")), void k(!0);
          }
          if (/^\d+\.{1}\d{3}/.test(t.target.value))
            return (
              t.target.value < a &&
                ((L.value = a), (N.value = this.value), e(N, L)),
              void (L.value =
                Math.round(100 * (Number(t.target.value) + Number.EPSILON)) /
                100)
            );
          Number(t.target.value.replaceAll(",", "")) <= a ||
            /\.$/.test(t.target.value) ||
            /^\.|[^0-9^\.]|(?<=\d)\.0$/.test(t.target.value) ||
            ((N.value = this.value), e(N, L), k(!0));
        }),
      L &&
        c &&
        L.addEventListener("change", function (t) {
          (L.value = t.target.value.replaceAll(",", "")),
            (0 === t.target.value.length || /\.$/.test(t.target.value)) &&
              (L.value = N.getAttribute("min")),
            (N.value = L.value),
            e(N, L);
          var c = Number(t.target.value.replaceAll(",", ""));
          (L.value = c.toLocaleString("en-in")),
            k(!0),
            (u = {
              loanAmount: i.loanAmount,
              loanTenure: i.loanTenure,
              interestRate: i.interestRate,
              emi: i.emi,
              interestAmount: i.interestAmount,
              totalAmountPayable: i.totalAmountPayable,
            }),
            o(u, this, "input", a, n, l, r, "home_loan_emi_calculator");
        }),
      $(".emi-calculator .calc-apply-online").off("click"),
      $(".emi-calculator .calc-apply-online").on("click", function (e) {
        k(!1);
        let o = $(this).text().trim().replace(/ /g, "_").toLowerCase(),
          u = $(this).attr("href"),
          c = {
            linkInfo: {
              linkName: o,
              linkType: "link",
              linkPosition: n + ":home_loan_emi_calculator",
              linkhref: u || "",
            },
            userInfo: {
              loanAmount: i.loanAmount,
              loanTenure: i.loanTenure,
              interestRate: i.interestRate,
              emi: i.emi,
              interestAmount: i.interestAmount,
              totalAmountPayable: i.totalAmountPayable,
            },
          };
        if (
          (t("click", a, n, l, r, c), $(this).hasClass("instant-call-modal"))
        ) {
          var m = $(this)
              .parents(".emi-calculator")
              .find("[name=calFormName]")
              .val()
              .trim()
              .replace(/ /g, "_")
              .toLowerCase(),
            s = $(this)
              .parents(".emi-calculator")
              .find("[name=calFormId]")
              .val()
              .trim()
              .replace(/ /g, "_")
              .toLowerCase();
          (c = { userInfo: c.userInfo, formInfo: { formName: m, formId: s } }),
            localStorage.setItem("formInfo", JSON.stringify(c.formInfo)),
            setTimeout(() => {
              t("formload", a + ":" + m, m, a + ":" + m, r, c);
            }, 1e3);
        }
      }),
      $(".result-details-link").on("click", function () {
        setTimeout(function () {
          $("html, body").animate(
            { scrollTop: $("#table-scroll").offset().top - 100 },
            200
          );
        });
      }),
      $(".emi.result-details-link").on("click", function (e) {
        let o = $(this).text().trim().replace(/ /g, "_").toLowerCase(),
          u = $(this).attr("href"),
          c = {
            linkInfo: {
              linkName: o,
              linkType: "link",
              linkPosition: n + ":home_loan_emi_calculator",
              linkhref: u,
            },
            userInfo: {
              loanAmount: i.loanAmount,
              loanTenure: i.loanTenure,
              interestRate: i.interestRate,
              emi: i.emi,
              interestAmount: i.interestAmount,
              totalAmountPayable: i.totalAmountPayable,
            },
          };
        t("click", a, n, l, r, c);
      });
  }
  function n(e, t, a, n, l, r) {
    window.adobeDataLayer.push({
      event: e,
      eventInfo: { eventName: e },
      pageInfo: {
        pageName: t,
        pageCategory: a,
        pageSubCategory: n,
        language: l,
      },
      ...r,
    });
  }
  var l = document
      .getElementById("page-name")
      .value.replace(/ /g, "_")
      .toLowerCase(),
    r = document
      .getElementById("page-category")
      .value.replace(/ /g, "_")
      .toLowerCase();
  if (
    window.location.href.includes("deposits") &&
    window.location.href.includes("#")
  )
    var o = window.location.href
      .split("#")[1]
      .trim()
      .replace("-", "_")
      .toLowerCase();
  else
    var o = document
      .getElementById("page-subcategory")
      .value.replace(/ /g, "_")
      .toLowerCase();
  if (
    null !== document.querySelector(".region-select .cmp-form-options__field")
  )
    var i = document.querySelector(
      ".region-select .cmp-form-options__field"
    ).value;
  else var i = "english";
  if (null !== document.querySelector(".label-none .cmp-form-options__field"))
    i = document.querySelector(".label-none .cmp-form-options__field").value;
  else i = "english";
  function u(e, t, a, l, r, o, i, u) {
    let c = {
      linkInfo: {
        linkName:
          "changed_" +
          $(t)
            .closest(".calculator-inp-wrap")
            .find(".calculator-inp-label")
            .text()
            .trim()
            .replace(/\(|\)/g, "")
            .replace(/ /g, "_")
            .toLowerCase(),
        linkPosition: r + ":" + o,
        linkType: "slider",
        linkhref: "",
      },
      userInfo: e,
    };
    ("afforability_calculator" != u &&
      "home_loan_eligibility_calculator" != u &&
      "home_loan_emi_calculator" != u &&
      "refinance_calculator" != u) ||
      (c.linkInfo.linkPosition = r + ":" + u),
      "range" == t &&
        "refinance-calculator" ==
          t.$element.closest(".panel-active").attr("id") &&
        ((u = t.$element
          .closest(".panel-active")
          .attr("id")
          .replaceAll("-", "_")
          .toLowerCase()),
        (c.linkInfo.linkPosition = r + ":" + u)),
      n("click", l, r, o, i, c);
  }
  document.addEventListener("DOMContentLoaded", function () {
    a(n, l, r, o, i, u, t, undefined, !0);
  });
})();


// Example usage based on user input:

newValue=20;
 // Access the chart and update the dynamic text
 var chart = Highcharts.charts[0]; // Assuming this is the first chart on the page

//  3,24,330.1666666667