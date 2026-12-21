import "@typespec/http";
import "./jsonapi.tsp";

using Http;

@doc("A summary of a successful HEM calculation to determine compliance with the Future Homes Standard (FHS).")
model JsonApiFhsComplianceResponse {
  data: FhsComplianceResponse,
  meta: FhsMeta
}

model FhsComplianceResponse {
  /**
   * The calculated DER (Dwelling Emission Rate) of the building. Unit: kgCO₂e/m².yr.
   */
  @example(29.85458751264378)
  dwelling_emission_rate: numeric;

  /**
   * The determined TER (Target Emission Rate) used for the calculation for this building. Unit: kgCO₂e/m².yr.
   */
  @example(31.61130283648656)
  target_emission_rate: numeric;

  /**
   * Whether this calculation determines that the building with the provided properties complies with the Future Homes Standard for emission rate.
   */
  @example(true)
  emission_rate_compliant: boolean;

  /**
   * The calculated DPER (Dwelling Primary Energy Rate) of the building. Unit: kWh/m².yr.
   */
  @example(275.95387516860916)
  dwelling_primary_energy_rate: numeric;

  /**
   * The determined TPER (Target Primary Energy Rate) used for the calculation for this building. Unit: kWh/m².yr.
   */
  @example(254.87527761542435)
  target_primary_energy_rate: numeric;

  /**
   * Whether the calculated Dwelling Primary Energy Rate is compliant with FHS.
   */
  @example(false)
  primary_energy_rate_compliant: boolean;

  /**
   * The calculated DFEE (Dwelling Fabric Energy Efficiency) of the building. Unit: kWh/m².yr.
   */
  @example(40.96297004171527)
  dwelling_fabric_energy_efficiency: numeric;

  /**
   * The determined TPEE (Target Fabric Energy Efficiency) of the building. Unit: kWh/m².yr.
   */
  @example(33.723746175514904)
  target_fabric_energy_efficiency: numeric;

  /**
   * Whether the calculated Dwelling Fabric Energy Efficiency is compliant with FHS.
   */
  @example(false)
  fabric_energy_efficiency_compliant: boolean;

  energy_demand: FhsEnergyDemand;
  delivered_energy_use: FhsDeliveredEnergyUse;
  @example(#{
    total: #{ actual: 71500.38639840852, notional: 56871.07972553885 },
    `mains elec`: #{ actual: 70646.73200760827, notional: 56017.425334738604 },
    `mains gas`: #{ actual: 853.6543908002442, notional: 853.6543908002442 }
  })
  energy_use_by_fuel: Record<FhsEnergyPerformanceValue>;
}

model FhsEnergyDemand {
  @example(#{ actual: 17.16356340928921, notional: 25.760607155988687 })
  space_heating: FhsEnergyPerformanceValue;
   @example(#{ actual: -64.17328615921666, notional: -56.074844460081685 })
  space_cooling: FhsEnergyPerformanceValue;
}

model FhsDeliveredEnergyUse {
  @example(#{ actual: 175.24604509413854, notional: 139.38990128808544})
  total: FhsEnergyPerformanceValue;
  @example(#{
    mechvent1: #{ actual: 0.34781063416353913, notional: 0 },
    total: #{ actual: 175.24604509413854, notional: 139.38990128808544 },
    lighting: #{ actual: 0.004627869797161936, notional: 0.0021596725720089346 },
    Clothes_washing: #{ actual: 108.1879413550729, notional: 108.1879413550729 },
    Fridge: #{ actual: 2.1862745085161106, notional: 2.1862745085161106 },
    Oven: #{ actual: 1.589614115685917, notional: 1.589614115685917 },
    Kettle: #{ actual: 1.0357616579409936, notional: 1.0357616579409936 },
    Microwave: #{ actual: 0.2989791338236019, notional: 0.2989791338236019 },
    Otherdevices: #{ actual: 8.318576377200134, notional: 8.318576377200134 },
    immersion: #{ actual: 14.483917676567225, notional: 0.0 },
    main1: #{ actual: 31.70746941267138, notional: 0.0 },
    main2: #{ actual: 1.3349625945025114, notional: 0.0 },
    `cooling system1`: #{ actual: 0.05116606530398112, notional: 0.04417504143392989 },
    `cooling system2`: #{ actual: 3.6066535193630824, notional: 2.1109348259253 },
    Hobs: #{ actual: 2.09229017353001, notional: 2.09229017353001 },
  })
  by_system: Record<FhsEnergyPerformanceValue>;
}

model FhsEnergyPerformanceValue {
  /**
   * The actual measured energy performance for a particular metric. Unit: kWh/m².yr.
   */
  actual: numeric;

  /**
   * The notional energy performance for a particular metric. Unit: kWh/m².yr.
   */
  notional: numeric;
}

model FhsMeta {
  /**
   * An identifier representing which version of HEM (the specification) was used, or available to be used, in this calculation.
   */
  @example("1.0.0a9")
  hem_version: string;

  /**
   * The date when the version of the HEM specification being used was published. Format: YYYY-MM-DD.
   */
  @example(plainDate.fromISO("2025-02-15"))
  hem_version_date: plainDate;

  /**
   * An identifier representing which version of FHS (Future Homes Standard) (the specification) was used, or available to be used, in this calculation.
   */
  @example("1.0.0a9")
  fhs_version: string;

  /**
   * The date when the version of the FHS specification being used was published. Format: YYYY-MM-DD.
   */
  @example(plainDate.fromISO("2025-02-15"))
  fhs_version_date: plainDate;

  /**
   * A unique identifier, usually a SHA, for the version of the HEM software library being used for this calculation.
   */
  @example("521c68bd9c715f82205d7d1afd7b88d038839d26")
  software_version?: string;

  /**
   * A unique identifier for the request made against this ECaaS service. This can be referenced when e.g. raising support queries.
   */
  @example("b6e02d18-f919-490e-bd1b-40d85d8ac456")
  ecaas_request_id?: string;
}

model FhsDataResponse<T> {
    data: T,
    meta: FhsMeta
}

model FhsErrorResponseBodyNoMeta {
    errors: JsonApiOnePointOneErrors;
}

model FhsErrorResponseBody {
    ...FhsErrorResponseBodyNoMeta,
    meta: FhsMeta;
}

model JsonTypeResponse {
  @header contentType: "application/vnd.api+json"
}

model FhsErrorResponse<Status> {
  ...Response<Status>,
  ...JsonTypeResponse,
  @body body: FhsErrorResponseBody;
}

@doc("A summary of a successful HEM calculation to determine compliance with the Future Homes Standard (FHS).")
model FhsOkResponse<T> {
    ...OkResponse,
    ...JsonTypeResponse,
    ...Body<FhsDataResponse<T>>
}

@doc("An error denoting that the request could not be processed by the calculator.")
model FhsUnprocessableError {
  ...FhsErrorResponse<422>
}

@doc("An error denoting that an error happened at some stage in the ECaaS engine when processing the request.")
model FhsCalculationFailedError {
  ...FhsErrorResponse<500>
}

@doc("An error denoting that the request has exercised an area of the HEM engine that has not yet been implemented in the MHCLG project.")
model FhsUnimplementedError {
  ...FhsErrorResponse<501>
}

@doc("An error denoting a possibly temporary outage of an internal service used for processing requests")
model ServiceUnavailableError {
  ...FhsErrorResponse<503>
}

@doc("An error denoting that a calculation in the ECaaS engine took too long, and the API timed out awaiting a response.")
model FhsCalculationTimedOutError {
  ...Response<504>,
  ...JsonTypeResponse,
  @body body: FhsErrorResponseBodyNoMeta;
}
