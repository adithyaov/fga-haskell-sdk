{-# LANGUAGE GeneralizedNewtypeDeriving #-}
{-# LANGUAGE DeriveDataTypeable         #-}
{-# LANGUAGE DeriveGeneric              #-}
{-# LANGUAGE DuplicateRecordFields      #-}
{-# OPTIONS_GHC -fno-warn-unused-binds -fno-warn-unused-imports #-}

module OpenFGA.Types (
  AbortedMessageResponse (..),
  Any (..),
  Assertion (..),
  AssertionTupleKey (..),
  AuthErrorCode (..),
  AuthorizationModel (..),
  BatchCheckItem (..),
  BatchCheckRequest (..),
  BatchCheckResponse (..),
  BatchCheckSingleResult (..),
  CheckError (..),
  CheckRequest (..),
  CheckRequestTupleKey (..),
  CheckResponse (..),
  Computed (..),
  Condition (..),
  ConditionMetadata (..),
  ConditionParamTypeRef (..),
  ConsistencyPreference (..),
  ContextualTupleKeys (..),
  CreateStoreRequest (..),
  CreateStoreResponse (..),
  Difference (..),
  ErrorCode (..),
  ExpandRequest (..),
  ExpandRequestTupleKey (..),
  ExpandResponse (..),
  FgaObject (..),
  ForbiddenResponse (..),
  GetStoreResponse (..),
  InternalErrorCode (..),
  InternalErrorMessageResponse (..),
  Leaf (..),
  ListObjectsRequest (..),
  ListObjectsResponse (..),
  ListStoresResponse (..),
  ListUsersRequest (..),
  ListUsersResponse (..),
  Metadata (..),
  Node (..),
  Nodes (..),
  NotFoundErrorCode (..),
  NullValue (..),
  ObjectRelation (..),
  PathUnknownErrorMessageResponse (..),
  ReadAssertionsResponse (..),
  ReadAuthorizationModelResponse (..),
  ReadAuthorizationModelsResponse (..),
  ReadChangesResponse (..),
  ReadRequest (..),
  ReadRequestTupleKey (..),
  ReadResponse (..),
  RelationMetadata (..),
  RelationReference (..),
  RelationshipCondition (..),
  SourceInfo (..),
  Status (..),
  Store (..),
  Tuple (..),
  TupleChange (..),
  TupleKey (..),
  TupleKeyWithoutCondition (..),
  TupleOperation (..),
  TupleToUserset (..),
  TypeDefinition (..),
  TypeName (..),
  TypedWildcard (..),
  UnauthenticatedResponse (..),
  UnprocessableContentErrorCode (..),
  UnprocessableContentMessageResponse (..),
  User (..),
  UserTypeFilter (..),
  Users (..),
  Userset (..),
  UsersetTree (..),
  UsersetTreeDifference (..),
  UsersetTreeTupleToUserset (..),
  UsersetUser (..),
  Usersets (..),
  ValidationErrorMessageResponse (..),
  WriteAssertionsRequest (..),
  WriteAuthorizationModelRequest (..),
  WriteAuthorizationModelResponse (..),
  WriteRequest (..),
  WriteRequestDeletes (..),
  WriteRequestWrites (..),
  ) where

import Data.Data (Data)
import Data.UUID (UUID)
import Data.List (lookup)
import Data.Maybe (fromMaybe)
import Data.Aeson (Value, FromJSON(..), ToJSON(..), genericToJSON, genericParseJSON)
import Data.Aeson.Types (Options(..), defaultOptions)
import Data.Set (Set)
import Data.Text (Text)
import Data.Time
import Data.Swagger (ToSchema, declareNamedSchema)
import qualified Data.Swagger as Swagger
import qualified Data.Char as Char
import qualified Data.Text as T
import qualified Data.Map as Map
import GHC.Generics (Generic)


-- | 
data AbortedMessageResponse = AbortedMessageResponse
  { abortedMessageResponseCode :: Maybe Text -- ^ 
  , abortedMessageResponseMessage :: Maybe Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON AbortedMessageResponse where
  parseJSON = genericParseJSON optionsAbortedMessageResponse
instance ToJSON AbortedMessageResponse where
  toJSON = genericToJSON optionsAbortedMessageResponse

optionsAbortedMessageResponse :: Options
optionsAbortedMessageResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("abortedMessageResponseCode", )
      , ("abortedMessageResponseMessage", )
      ]


-- | 
newtype Any = Any { unAny :: (Map.Map Text Value) }
  deriving (Show, Eq, FromJSON, ToJSON, Generic, Data)

-- | 
data Assertion = Assertion
  { assertionTupleUnderscorekey :: AssertionTupleKey -- ^ 
  , assertionExpectation :: Bool -- ^ 
  , assertionContextualUnderscoretuples :: Maybe [TupleKey] -- ^ 
  , assertionContext :: Maybe Value -- ^ Additional request context that will be used to evaluate any ABAC conditions encountered in the query evaluation.
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Assertion where
  parseJSON = genericParseJSON optionsAssertion
instance ToJSON Assertion where
  toJSON = genericToJSON optionsAssertion

optionsAssertion :: Options
optionsAssertion =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("assertionTupleUnderscorekey", )
      , ("assertionExpectation", )
      , ("assertionContextualUnderscoretuples", )
      , ("assertionContext", )
      ]


-- | 
data AssertionTupleKey = AssertionTupleKey
  { assertionTupleKeyObject :: Text -- ^ 
  , assertionTupleKeyRelation :: Text -- ^ 
  , assertionTupleKeyUser :: Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON AssertionTupleKey where
  parseJSON = genericParseJSON optionsAssertionTupleKey
instance ToJSON AssertionTupleKey where
  toJSON = genericToJSON optionsAssertionTupleKey

optionsAssertionTupleKey :: Options
optionsAssertionTupleKey =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("assertionTupleKeyObject", )
      , ("assertionTupleKeyRelation", )
      , ("assertionTupleKeyUser", )
      ]


-- | 
data AuthErrorCode = AuthErrorCode
  { 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON AuthErrorCode where
  parseJSON = genericParseJSON optionsAuthErrorCode
instance ToJSON AuthErrorCode where
  toJSON = genericToJSON optionsAuthErrorCode

optionsAuthErrorCode :: Options
optionsAuthErrorCode =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ 
      ]


-- | 
data AuthorizationModel = AuthorizationModel
  { authorizationModelId :: Text -- ^ 
  , authorizationModelSchemaUnderscoreversion :: Text -- ^ 
  , authorizationModelTypeUnderscoredefinitions :: [TypeDefinition] -- ^ 
  , authorizationModelConditions :: Maybe (Map.Map String Condition) -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON AuthorizationModel where
  parseJSON = genericParseJSON optionsAuthorizationModel
instance ToJSON AuthorizationModel where
  toJSON = genericToJSON optionsAuthorizationModel

optionsAuthorizationModel :: Options
optionsAuthorizationModel =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("authorizationModelId", )
      , ("authorizationModelSchemaUnderscoreversion", )
      , ("authorizationModelTypeUnderscoredefinitions", )
      , ("authorizationModelConditions", )
      ]


-- | 
data BatchCheckItem = BatchCheckItem
  { batchCheckItemTupleUnderscorekey :: CheckRequestTupleKey -- ^ 
  , batchCheckItemContextualUnderscoretuples :: Maybe ContextualTupleKeys -- ^ 
  , batchCheckItemContext :: Maybe Value -- ^ 
  , batchCheckItemCorrelationUnderscoreid :: Text -- ^ correlation_id must be a string containing only letters, numbers, or hyphens, with length ≤ 36 characters.
  } deriving (Show, Eq, Generic, Data)

instance FromJSON BatchCheckItem where
  parseJSON = genericParseJSON optionsBatchCheckItem
instance ToJSON BatchCheckItem where
  toJSON = genericToJSON optionsBatchCheckItem

optionsBatchCheckItem :: Options
optionsBatchCheckItem =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("batchCheckItemTupleUnderscorekey", )
      , ("batchCheckItemContextualUnderscoretuples", )
      , ("batchCheckItemContext", )
      , ("batchCheckItemCorrelationUnderscoreid", )
      ]


-- | 
data BatchCheckRequest = BatchCheckRequest
  { batchCheckRequestChecks :: [BatchCheckItem] -- ^ 
  , batchCheckRequestAuthorizationUnderscoremodelUnderscoreid :: Maybe Text -- ^ 
  , batchCheckRequestConsistency :: Maybe ConsistencyPreference -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON BatchCheckRequest where
  parseJSON = genericParseJSON optionsBatchCheckRequest
instance ToJSON BatchCheckRequest where
  toJSON = genericToJSON optionsBatchCheckRequest

optionsBatchCheckRequest :: Options
optionsBatchCheckRequest =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("batchCheckRequestChecks", )
      , ("batchCheckRequestAuthorizationUnderscoremodelUnderscoreid", )
      , ("batchCheckRequestConsistency", )
      ]


-- | 
data BatchCheckResponse = BatchCheckResponse
  { batchCheckResponseResult :: Maybe (Map.Map String BatchCheckSingleResult) -- ^ map keys are the correlation_id values from the BatchCheckItems in the request
  } deriving (Show, Eq, Generic, Data)

instance FromJSON BatchCheckResponse where
  parseJSON = genericParseJSON optionsBatchCheckResponse
instance ToJSON BatchCheckResponse where
  toJSON = genericToJSON optionsBatchCheckResponse

optionsBatchCheckResponse :: Options
optionsBatchCheckResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("batchCheckResponseResult", )
      ]


-- | 
data BatchCheckSingleResult = BatchCheckSingleResult
  { batchCheckSingleResultAllowed :: Maybe Bool -- ^ 
  , batchCheckSingleResultError :: Maybe CheckError -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON BatchCheckSingleResult where
  parseJSON = genericParseJSON optionsBatchCheckSingleResult
instance ToJSON BatchCheckSingleResult where
  toJSON = genericToJSON optionsBatchCheckSingleResult

optionsBatchCheckSingleResult :: Options
optionsBatchCheckSingleResult =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("batchCheckSingleResultAllowed", )
      , ("batchCheckSingleResultError", )
      ]


-- | 
data CheckError = CheckError
  { checkErrorInputUnderscoreerror :: Maybe ErrorCode -- ^ 
  , checkErrorInternalUnderscoreerror :: Maybe InternalErrorCode -- ^ 
  , checkErrorMessage :: Maybe Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON CheckError where
  parseJSON = genericParseJSON optionsCheckError
instance ToJSON CheckError where
  toJSON = genericToJSON optionsCheckError

optionsCheckError :: Options
optionsCheckError =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("checkErrorInputUnderscoreerror", )
      , ("checkErrorInternalUnderscoreerror", )
      , ("checkErrorMessage", )
      ]


-- | 
data CheckRequest = CheckRequest
  { checkRequestTupleUnderscorekey :: CheckRequestTupleKey -- ^ 
  , checkRequestContextualUnderscoretuples :: Maybe ContextualTupleKeys -- ^ 
  , checkRequestAuthorizationUnderscoremodelUnderscoreid :: Maybe Text -- ^ 
  , checkRequestTrace :: Maybe Bool -- ^ Defaults to false. Making it true has performance implications.
  , checkRequestContext :: Maybe Value -- ^ Additional request context that will be used to evaluate any ABAC conditions encountered in the query evaluation.
  , checkRequestConsistency :: Maybe ConsistencyPreference -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON CheckRequest where
  parseJSON = genericParseJSON optionsCheckRequest
instance ToJSON CheckRequest where
  toJSON = genericToJSON optionsCheckRequest

optionsCheckRequest :: Options
optionsCheckRequest =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("checkRequestTupleUnderscorekey", )
      , ("checkRequestContextualUnderscoretuples", )
      , ("checkRequestAuthorizationUnderscoremodelUnderscoreid", )
      , ("checkRequestTrace", )
      , ("checkRequestContext", )
      , ("checkRequestConsistency", )
      ]


-- | 
data CheckRequestTupleKey = CheckRequestTupleKey
  { checkRequestTupleKeyUser :: Text -- ^ 
  , checkRequestTupleKeyRelation :: Text -- ^ 
  , checkRequestTupleKeyObject :: Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON CheckRequestTupleKey where
  parseJSON = genericParseJSON optionsCheckRequestTupleKey
instance ToJSON CheckRequestTupleKey where
  toJSON = genericToJSON optionsCheckRequestTupleKey

optionsCheckRequestTupleKey :: Options
optionsCheckRequestTupleKey =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("checkRequestTupleKeyUser", )
      , ("checkRequestTupleKeyRelation", )
      , ("checkRequestTupleKeyObject", )
      ]


-- | 
data CheckResponse = CheckResponse
  { checkResponseAllowed :: Maybe Bool -- ^ 
  , checkResponseResolution :: Maybe Text -- ^ For internal use only.
  } deriving (Show, Eq, Generic, Data)

instance FromJSON CheckResponse where
  parseJSON = genericParseJSON optionsCheckResponse
instance ToJSON CheckResponse where
  toJSON = genericToJSON optionsCheckResponse

optionsCheckResponse :: Options
optionsCheckResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("checkResponseAllowed", )
      , ("checkResponseResolution", )
      ]


-- | 
data Computed = Computed
  { computedUserset :: Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Computed where
  parseJSON = genericParseJSON optionsComputed
instance ToJSON Computed where
  toJSON = genericToJSON optionsComputed

optionsComputed :: Options
optionsComputed =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("computedUserset", )
      ]


-- | 
data Condition = Condition
  { conditionName :: Text -- ^ 
  , conditionExpression :: Text -- ^ A Google CEL expression, expressed as a string.
  , conditionParameters :: Maybe (Map.Map String ConditionParamTypeRef) -- ^ A map of parameter names to the parameter's defined type reference.
  , conditionMetadata :: Maybe ConditionMetadata -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Condition where
  parseJSON = genericParseJSON optionsCondition
instance ToJSON Condition where
  toJSON = genericToJSON optionsCondition

optionsCondition :: Options
optionsCondition =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("conditionName", )
      , ("conditionExpression", )
      , ("conditionParameters", )
      , ("conditionMetadata", )
      ]


-- | 
data ConditionMetadata = ConditionMetadata
  { conditionMetadataModule :: Maybe Text -- ^ 
  , conditionMetadataSourceUnderscoreinfo :: Maybe SourceInfo -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ConditionMetadata where
  parseJSON = genericParseJSON optionsConditionMetadata
instance ToJSON ConditionMetadata where
  toJSON = genericToJSON optionsConditionMetadata

optionsConditionMetadata :: Options
optionsConditionMetadata =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("conditionMetadataModule", )
      , ("conditionMetadataSourceUnderscoreinfo", )
      ]


-- | 
data ConditionParamTypeRef = ConditionParamTypeRef
  { conditionParamTypeRefTypeUnderscorename :: TypeName -- ^ 
  , conditionParamTypeRefGenericUnderscoretypes :: Maybe [ConditionParamTypeRef] -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ConditionParamTypeRef where
  parseJSON = genericParseJSON optionsConditionParamTypeRef
instance ToJSON ConditionParamTypeRef where
  toJSON = genericToJSON optionsConditionParamTypeRef

optionsConditionParamTypeRef :: Options
optionsConditionParamTypeRef =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("conditionParamTypeRefTypeUnderscorename", )
      , ("conditionParamTypeRefGenericUnderscoretypes", )
      ]


-- | Controls the consistency preferences when calling the query APIs.   - UNSPECIFIED: Default if not set. Behavior will be the same as MINIMIZE_LATENCY.  - MINIMIZE_LATENCY: Minimize latency at the potential expense of lower consistency.  - HIGHER_CONSISTENCY: Prefer higher consistency, at the potential expense of increased latency.
data ConsistencyPreference = ConsistencyPreference
  { 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ConsistencyPreference where
  parseJSON = genericParseJSON optionsConsistencyPreference
instance ToJSON ConsistencyPreference where
  toJSON = genericToJSON optionsConsistencyPreference

optionsConsistencyPreference :: Options
optionsConsistencyPreference =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ 
      ]


-- | 
data ContextualTupleKeys = ContextualTupleKeys
  { contextualTupleKeysTupleUnderscorekeys :: [TupleKey] -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ContextualTupleKeys where
  parseJSON = genericParseJSON optionsContextualTupleKeys
instance ToJSON ContextualTupleKeys where
  toJSON = genericToJSON optionsContextualTupleKeys

optionsContextualTupleKeys :: Options
optionsContextualTupleKeys =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("contextualTupleKeysTupleUnderscorekeys", )
      ]


-- | 
data CreateStoreRequest = CreateStoreRequest
  { createStoreRequestName :: Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON CreateStoreRequest where
  parseJSON = genericParseJSON optionsCreateStoreRequest
instance ToJSON CreateStoreRequest where
  toJSON = genericToJSON optionsCreateStoreRequest

optionsCreateStoreRequest :: Options
optionsCreateStoreRequest =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("createStoreRequestName", )
      ]


-- | 
data CreateStoreResponse = CreateStoreResponse
  { createStoreResponseId :: Text -- ^ 
  , createStoreResponseName :: Text -- ^ 
  , createStoreResponseCreatedUnderscoreat :: UTCTime -- ^ 
  , createStoreResponseUpdatedUnderscoreat :: UTCTime -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON CreateStoreResponse where
  parseJSON = genericParseJSON optionsCreateStoreResponse
instance ToJSON CreateStoreResponse where
  toJSON = genericToJSON optionsCreateStoreResponse

optionsCreateStoreResponse :: Options
optionsCreateStoreResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("createStoreResponseId", )
      , ("createStoreResponseName", )
      , ("createStoreResponseCreatedUnderscoreat", )
      , ("createStoreResponseUpdatedUnderscoreat", )
      ]


-- | 
data Difference = Difference
  { differenceBase :: Userset -- ^ 
  , differenceSubtract :: Userset -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Difference where
  parseJSON = genericParseJSON optionsDifference
instance ToJSON Difference where
  toJSON = genericToJSON optionsDifference

optionsDifference :: Options
optionsDifference =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("differenceBase", )
      , ("differenceSubtract", )
      ]


-- | 
data ErrorCode = ErrorCode
  { 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ErrorCode where
  parseJSON = genericParseJSON optionsErrorCode
instance ToJSON ErrorCode where
  toJSON = genericToJSON optionsErrorCode

optionsErrorCode :: Options
optionsErrorCode =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ 
      ]


-- | 
data ExpandRequest = ExpandRequest
  { expandRequestTupleUnderscorekey :: ExpandRequestTupleKey -- ^ 
  , expandRequestAuthorizationUnderscoremodelUnderscoreid :: Maybe Text -- ^ 
  , expandRequestConsistency :: Maybe ConsistencyPreference -- ^ 
  , expandRequestContextualUnderscoretuples :: Maybe ContextualTupleKeys -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ExpandRequest where
  parseJSON = genericParseJSON optionsExpandRequest
instance ToJSON ExpandRequest where
  toJSON = genericToJSON optionsExpandRequest

optionsExpandRequest :: Options
optionsExpandRequest =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("expandRequestTupleUnderscorekey", )
      , ("expandRequestAuthorizationUnderscoremodelUnderscoreid", )
      , ("expandRequestConsistency", )
      , ("expandRequestContextualUnderscoretuples", )
      ]


-- | 
data ExpandRequestTupleKey = ExpandRequestTupleKey
  { expandRequestTupleKeyRelation :: Text -- ^ 
  , expandRequestTupleKeyObject :: Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ExpandRequestTupleKey where
  parseJSON = genericParseJSON optionsExpandRequestTupleKey
instance ToJSON ExpandRequestTupleKey where
  toJSON = genericToJSON optionsExpandRequestTupleKey

optionsExpandRequestTupleKey :: Options
optionsExpandRequestTupleKey =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("expandRequestTupleKeyRelation", )
      , ("expandRequestTupleKeyObject", )
      ]


-- | 
data ExpandResponse = ExpandResponse
  { expandResponseTree :: Maybe UsersetTree -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ExpandResponse where
  parseJSON = genericParseJSON optionsExpandResponse
instance ToJSON ExpandResponse where
  toJSON = genericToJSON optionsExpandResponse

optionsExpandResponse :: Options
optionsExpandResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("expandResponseTree", )
      ]


-- | Object represents an OpenFGA Object.  An Object is composed of a type and identifier (e.g. &#39;document:1&#39;)  See https://openfga.dev/docs/concepts#what-is-an-object
data FgaObject = FgaObject
  { fgaObjectType :: Text -- ^ 
  , fgaObjectId :: Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON FgaObject where
  parseJSON = genericParseJSON optionsFgaObject
instance ToJSON FgaObject where
  toJSON = genericToJSON optionsFgaObject

optionsFgaObject :: Options
optionsFgaObject =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("fgaObjectType", )
      , ("fgaObjectId", )
      ]


-- | 
data ForbiddenResponse = ForbiddenResponse
  { forbiddenResponseCode :: Maybe AuthErrorCode -- ^ 
  , forbiddenResponseMessage :: Maybe Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ForbiddenResponse where
  parseJSON = genericParseJSON optionsForbiddenResponse
instance ToJSON ForbiddenResponse where
  toJSON = genericToJSON optionsForbiddenResponse

optionsForbiddenResponse :: Options
optionsForbiddenResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("forbiddenResponseCode", )
      , ("forbiddenResponseMessage", )
      ]


-- | 
data GetStoreResponse = GetStoreResponse
  { getStoreResponseId :: Text -- ^ 
  , getStoreResponseName :: Text -- ^ 
  , getStoreResponseCreatedUnderscoreat :: UTCTime -- ^ 
  , getStoreResponseUpdatedUnderscoreat :: UTCTime -- ^ 
  , getStoreResponseDeletedUnderscoreat :: Maybe UTCTime -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON GetStoreResponse where
  parseJSON = genericParseJSON optionsGetStoreResponse
instance ToJSON GetStoreResponse where
  toJSON = genericToJSON optionsGetStoreResponse

optionsGetStoreResponse :: Options
optionsGetStoreResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("getStoreResponseId", )
      , ("getStoreResponseName", )
      , ("getStoreResponseCreatedUnderscoreat", )
      , ("getStoreResponseUpdatedUnderscoreat", )
      , ("getStoreResponseDeletedUnderscoreat", )
      ]


-- | 
data InternalErrorCode = InternalErrorCode
  { 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON InternalErrorCode where
  parseJSON = genericParseJSON optionsInternalErrorCode
instance ToJSON InternalErrorCode where
  toJSON = genericToJSON optionsInternalErrorCode

optionsInternalErrorCode :: Options
optionsInternalErrorCode =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ 
      ]


-- | 
data InternalErrorMessageResponse = InternalErrorMessageResponse
  { internalErrorMessageResponseCode :: Maybe InternalErrorCode -- ^ 
  , internalErrorMessageResponseMessage :: Maybe Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON InternalErrorMessageResponse where
  parseJSON = genericParseJSON optionsInternalErrorMessageResponse
instance ToJSON InternalErrorMessageResponse where
  toJSON = genericToJSON optionsInternalErrorMessageResponse

optionsInternalErrorMessageResponse :: Options
optionsInternalErrorMessageResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("internalErrorMessageResponseCode", )
      , ("internalErrorMessageResponseMessage", )
      ]


-- | A leaf node contains either - a set of users (which may be individual users, or usersets   referencing other relations) - a computed node, which is the result of a computed userset   value in the authorization model - a tupleToUserset nodes, containing the result of expanding   a tupleToUserset value in a authorization model.
data Leaf = Leaf
  { leafUsers :: Maybe Users -- ^ 
  , leafComputed :: Maybe Computed -- ^ 
  , leafTupleToUserset :: Maybe UsersetTreeTupleToUserset -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Leaf where
  parseJSON = genericParseJSON optionsLeaf
instance ToJSON Leaf where
  toJSON = genericToJSON optionsLeaf

optionsLeaf :: Options
optionsLeaf =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("leafUsers", )
      , ("leafComputed", )
      , ("leafTupleToUserset", )
      ]


-- | 
data ListObjectsRequest = ListObjectsRequest
  { listObjectsRequestAuthorizationUnderscoremodelUnderscoreid :: Maybe Text -- ^ 
  , listObjectsRequestType :: Text -- ^ 
  , listObjectsRequestRelation :: Text -- ^ 
  , listObjectsRequestUser :: Text -- ^ 
  , listObjectsRequestContextualUnderscoretuples :: Maybe ContextualTupleKeys -- ^ 
  , listObjectsRequestContext :: Maybe Value -- ^ Additional request context that will be used to evaluate any ABAC conditions encountered in the query evaluation.
  , listObjectsRequestConsistency :: Maybe ConsistencyPreference -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ListObjectsRequest where
  parseJSON = genericParseJSON optionsListObjectsRequest
instance ToJSON ListObjectsRequest where
  toJSON = genericToJSON optionsListObjectsRequest

optionsListObjectsRequest :: Options
optionsListObjectsRequest =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("listObjectsRequestAuthorizationUnderscoremodelUnderscoreid", )
      , ("listObjectsRequestType", )
      , ("listObjectsRequestRelation", )
      , ("listObjectsRequestUser", )
      , ("listObjectsRequestContextualUnderscoretuples", )
      , ("listObjectsRequestContext", )
      , ("listObjectsRequestConsistency", )
      ]


-- | 
data ListObjectsResponse = ListObjectsResponse
  { listObjectsResponseObjects :: [Text] -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ListObjectsResponse where
  parseJSON = genericParseJSON optionsListObjectsResponse
instance ToJSON ListObjectsResponse where
  toJSON = genericToJSON optionsListObjectsResponse

optionsListObjectsResponse :: Options
optionsListObjectsResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("listObjectsResponseObjects", )
      ]


-- | 
data ListStoresResponse = ListStoresResponse
  { listStoresResponseStores :: [Store] -- ^ 
  , listStoresResponseContinuationUnderscoretoken :: Text -- ^ The continuation token will be empty if there are no more stores.
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ListStoresResponse where
  parseJSON = genericParseJSON optionsListStoresResponse
instance ToJSON ListStoresResponse where
  toJSON = genericToJSON optionsListStoresResponse

optionsListStoresResponse :: Options
optionsListStoresResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("listStoresResponseStores", )
      , ("listStoresResponseContinuationUnderscoretoken", )
      ]


-- | 
data ListUsersRequest = ListUsersRequest
  { listUsersRequestAuthorizationUnderscoremodelUnderscoreid :: Maybe Text -- ^ 
  , listUsersRequestObject :: FgaObject -- ^ 
  , listUsersRequestRelation :: Text -- ^ 
  , listUsersRequestUserUnderscorefilters :: [UserTypeFilter] -- ^ The type of results returned. Only accepts exactly one value.
  , listUsersRequestContextualUnderscoretuples :: Maybe [TupleKey] -- ^ 
  , listUsersRequestContext :: Maybe Value -- ^ Additional request context that will be used to evaluate any ABAC conditions encountered in the query evaluation.
  , listUsersRequestConsistency :: Maybe ConsistencyPreference -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ListUsersRequest where
  parseJSON = genericParseJSON optionsListUsersRequest
instance ToJSON ListUsersRequest where
  toJSON = genericToJSON optionsListUsersRequest

optionsListUsersRequest :: Options
optionsListUsersRequest =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("listUsersRequestAuthorizationUnderscoremodelUnderscoreid", )
      , ("listUsersRequestObject", )
      , ("listUsersRequestRelation", )
      , ("listUsersRequestUserUnderscorefilters", )
      , ("listUsersRequestContextualUnderscoretuples", )
      , ("listUsersRequestContext", )
      , ("listUsersRequestConsistency", )
      ]


-- | 
data ListUsersResponse = ListUsersResponse
  { listUsersResponseUsers :: [User] -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ListUsersResponse where
  parseJSON = genericParseJSON optionsListUsersResponse
instance ToJSON ListUsersResponse where
  toJSON = genericToJSON optionsListUsersResponse

optionsListUsersResponse :: Options
optionsListUsersResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("listUsersResponseUsers", )
      ]


-- | 
data Metadata = Metadata
  { metadataRelations :: Maybe (Map.Map String RelationMetadata) -- ^ 
  , metadataModule :: Maybe Text -- ^ 
  , metadataSourceUnderscoreinfo :: Maybe SourceInfo -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Metadata where
  parseJSON = genericParseJSON optionsMetadata
instance ToJSON Metadata where
  toJSON = genericToJSON optionsMetadata

optionsMetadata :: Options
optionsMetadata =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("metadataRelations", )
      , ("metadataModule", )
      , ("metadataSourceUnderscoreinfo", )
      ]


-- | 
data Node = Node
  { nodeName :: Text -- ^ 
  , nodeLeaf :: Maybe Leaf -- ^ 
  , nodeDifference :: Maybe UsersetTreeDifference -- ^ 
  , nodeUnion :: Maybe Nodes -- ^ 
  , nodeIntersection :: Maybe Nodes -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Node where
  parseJSON = genericParseJSON optionsNode
instance ToJSON Node where
  toJSON = genericToJSON optionsNode

optionsNode :: Options
optionsNode =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("nodeName", )
      , ("nodeLeaf", )
      , ("nodeDifference", )
      , ("nodeUnion", )
      , ("nodeIntersection", )
      ]


-- | 
data Nodes = Nodes
  { nodesNodes :: [Node] -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Nodes where
  parseJSON = genericParseJSON optionsNodes
instance ToJSON Nodes where
  toJSON = genericToJSON optionsNodes

optionsNodes :: Options
optionsNodes =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("nodesNodes", )
      ]


-- | 
data NotFoundErrorCode = NotFoundErrorCode
  { 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON NotFoundErrorCode where
  parseJSON = genericParseJSON optionsNotFoundErrorCode
instance ToJSON NotFoundErrorCode where
  toJSON = genericToJSON optionsNotFoundErrorCode

optionsNotFoundErrorCode :: Options
optionsNotFoundErrorCode =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ 
      ]


-- | &#x60;NullValue&#x60; is a singleton enumeration to represent the null value for the &#x60;Value&#x60; type union.  The JSON representation for &#x60;NullValue&#x60; is JSON &#x60;null&#x60;.   - NULL_VALUE: Null value.
data NullValue = NullValue
  { 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON NullValue where
  parseJSON = genericParseJSON optionsNullValue
instance ToJSON NullValue where
  toJSON = genericToJSON optionsNullValue

optionsNullValue :: Options
optionsNullValue =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ 
      ]


-- | 
data ObjectRelation = ObjectRelation
  { objectRelationObject :: Maybe Text -- ^ 
  , objectRelationRelation :: Maybe Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ObjectRelation where
  parseJSON = genericParseJSON optionsObjectRelation
instance ToJSON ObjectRelation where
  toJSON = genericToJSON optionsObjectRelation

optionsObjectRelation :: Options
optionsObjectRelation =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("objectRelationObject", )
      , ("objectRelationRelation", )
      ]


-- | 
data PathUnknownErrorMessageResponse = PathUnknownErrorMessageResponse
  { pathUnknownErrorMessageResponseCode :: Maybe NotFoundErrorCode -- ^ 
  , pathUnknownErrorMessageResponseMessage :: Maybe Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON PathUnknownErrorMessageResponse where
  parseJSON = genericParseJSON optionsPathUnknownErrorMessageResponse
instance ToJSON PathUnknownErrorMessageResponse where
  toJSON = genericToJSON optionsPathUnknownErrorMessageResponse

optionsPathUnknownErrorMessageResponse :: Options
optionsPathUnknownErrorMessageResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("pathUnknownErrorMessageResponseCode", )
      , ("pathUnknownErrorMessageResponseMessage", )
      ]


-- | 
data ReadAssertionsResponse = ReadAssertionsResponse
  { readAssertionsResponseAuthorizationUnderscoremodelUnderscoreid :: Text -- ^ 
  , readAssertionsResponseAssertions :: Maybe [Assertion] -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ReadAssertionsResponse where
  parseJSON = genericParseJSON optionsReadAssertionsResponse
instance ToJSON ReadAssertionsResponse where
  toJSON = genericToJSON optionsReadAssertionsResponse

optionsReadAssertionsResponse :: Options
optionsReadAssertionsResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("readAssertionsResponseAuthorizationUnderscoremodelUnderscoreid", )
      , ("readAssertionsResponseAssertions", )
      ]


-- | 
data ReadAuthorizationModelResponse = ReadAuthorizationModelResponse
  { readAuthorizationModelResponseAuthorizationUnderscoremodel :: Maybe AuthorizationModel -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ReadAuthorizationModelResponse where
  parseJSON = genericParseJSON optionsReadAuthorizationModelResponse
instance ToJSON ReadAuthorizationModelResponse where
  toJSON = genericToJSON optionsReadAuthorizationModelResponse

optionsReadAuthorizationModelResponse :: Options
optionsReadAuthorizationModelResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("readAuthorizationModelResponseAuthorizationUnderscoremodel", )
      ]


-- | 
data ReadAuthorizationModelsResponse = ReadAuthorizationModelsResponse
  { readAuthorizationModelsResponseAuthorizationUnderscoremodels :: [AuthorizationModel] -- ^ 
  , readAuthorizationModelsResponseContinuationUnderscoretoken :: Maybe Text -- ^ The continuation token will be empty if there are no more models.
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ReadAuthorizationModelsResponse where
  parseJSON = genericParseJSON optionsReadAuthorizationModelsResponse
instance ToJSON ReadAuthorizationModelsResponse where
  toJSON = genericToJSON optionsReadAuthorizationModelsResponse

optionsReadAuthorizationModelsResponse :: Options
optionsReadAuthorizationModelsResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("readAuthorizationModelsResponseAuthorizationUnderscoremodels", )
      , ("readAuthorizationModelsResponseContinuationUnderscoretoken", )
      ]


-- | 
data ReadChangesResponse = ReadChangesResponse
  { readChangesResponseChanges :: [TupleChange] -- ^ 
  , readChangesResponseContinuationUnderscoretoken :: Maybe Text -- ^ The continuation token will be identical if there are no new changes.
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ReadChangesResponse where
  parseJSON = genericParseJSON optionsReadChangesResponse
instance ToJSON ReadChangesResponse where
  toJSON = genericToJSON optionsReadChangesResponse

optionsReadChangesResponse :: Options
optionsReadChangesResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("readChangesResponseChanges", )
      , ("readChangesResponseContinuationUnderscoretoken", )
      ]


-- | 
data ReadRequest = ReadRequest
  { readRequestTupleUnderscorekey :: Maybe ReadRequestTupleKey -- ^ 
  , readRequestPageUnderscoresize :: Maybe Int -- ^ 
  , readRequestContinuationUnderscoretoken :: Maybe Text -- ^ 
  , readRequestConsistency :: Maybe ConsistencyPreference -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ReadRequest where
  parseJSON = genericParseJSON optionsReadRequest
instance ToJSON ReadRequest where
  toJSON = genericToJSON optionsReadRequest

optionsReadRequest :: Options
optionsReadRequest =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("readRequestTupleUnderscorekey", )
      , ("readRequestPageUnderscoresize", )
      , ("readRequestContinuationUnderscoretoken", )
      , ("readRequestConsistency", )
      ]


-- | 
data ReadRequestTupleKey = ReadRequestTupleKey
  { readRequestTupleKeyUser :: Maybe Text -- ^ 
  , readRequestTupleKeyRelation :: Maybe Text -- ^ 
  , readRequestTupleKeyObject :: Maybe Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ReadRequestTupleKey where
  parseJSON = genericParseJSON optionsReadRequestTupleKey
instance ToJSON ReadRequestTupleKey where
  toJSON = genericToJSON optionsReadRequestTupleKey

optionsReadRequestTupleKey :: Options
optionsReadRequestTupleKey =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("readRequestTupleKeyUser", )
      , ("readRequestTupleKeyRelation", )
      , ("readRequestTupleKeyObject", )
      ]


-- | 
data ReadResponse = ReadResponse
  { readResponseTuples :: [Tuple] -- ^ 
  , readResponseContinuationUnderscoretoken :: Text -- ^ The continuation token will be empty if there are no more tuples.
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ReadResponse where
  parseJSON = genericParseJSON optionsReadResponse
instance ToJSON ReadResponse where
  toJSON = genericToJSON optionsReadResponse

optionsReadResponse :: Options
optionsReadResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("readResponseTuples", )
      , ("readResponseContinuationUnderscoretoken", )
      ]


-- | 
data RelationMetadata = RelationMetadata
  { relationMetadataDirectlyUnderscorerelatedUnderscoreuserUnderscoretypes :: Maybe [RelationReference] -- ^ 
  , relationMetadataModule :: Maybe Text -- ^ 
  , relationMetadataSourceUnderscoreinfo :: Maybe SourceInfo -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON RelationMetadata where
  parseJSON = genericParseJSON optionsRelationMetadata
instance ToJSON RelationMetadata where
  toJSON = genericToJSON optionsRelationMetadata

optionsRelationMetadata :: Options
optionsRelationMetadata =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("relationMetadataDirectlyUnderscorerelatedUnderscoreuserUnderscoretypes", )
      , ("relationMetadataModule", )
      , ("relationMetadataSourceUnderscoreinfo", )
      ]


-- | RelationReference represents a relation of a particular object type (e.g. &#39;document#viewer&#39;).
data RelationReference = RelationReference
  { relationReferenceType :: Text -- ^ 
  , relationReferenceRelation :: Maybe Text -- ^ 
  , relationReferenceWildcard :: Maybe Value -- ^ 
  , relationReferenceCondition :: Maybe Text -- ^ The name of a condition that is enforced over the allowed relation.
  } deriving (Show, Eq, Generic, Data)

instance FromJSON RelationReference where
  parseJSON = genericParseJSON optionsRelationReference
instance ToJSON RelationReference where
  toJSON = genericToJSON optionsRelationReference

optionsRelationReference :: Options
optionsRelationReference =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("relationReferenceType", )
      , ("relationReferenceRelation", )
      , ("relationReferenceWildcard", )
      , ("relationReferenceCondition", )
      ]


-- | 
data RelationshipCondition = RelationshipCondition
  { relationshipConditionName :: Text -- ^ A reference (by name) of the relationship condition defined in the authorization model.
  , relationshipConditionContext :: Maybe Value -- ^ Additional context/data to persist along with the condition. The keys must match the parameters defined by the condition, and the value types must match the parameter type definitions.
  } deriving (Show, Eq, Generic, Data)

instance FromJSON RelationshipCondition where
  parseJSON = genericParseJSON optionsRelationshipCondition
instance ToJSON RelationshipCondition where
  toJSON = genericToJSON optionsRelationshipCondition

optionsRelationshipCondition :: Options
optionsRelationshipCondition =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("relationshipConditionName", )
      , ("relationshipConditionContext", )
      ]


-- | 
data SourceInfo = SourceInfo
  { sourceInfoFile :: Maybe Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON SourceInfo where
  parseJSON = genericParseJSON optionsSourceInfo
instance ToJSON SourceInfo where
  toJSON = genericToJSON optionsSourceInfo

optionsSourceInfo :: Options
optionsSourceInfo =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("sourceInfoFile", )
      ]


-- | 
data Status = Status
  { statusCode :: Maybe Int -- ^ 
  , statusMessage :: Maybe Text -- ^ 
  , statusDetails :: Maybe [Any] -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Status where
  parseJSON = genericParseJSON optionsStatus
instance ToJSON Status where
  toJSON = genericToJSON optionsStatus

optionsStatus :: Options
optionsStatus =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("statusCode", )
      , ("statusMessage", )
      , ("statusDetails", )
      ]


-- | 
data Store = Store
  { storeId :: Text -- ^ 
  , storeName :: Text -- ^ 
  , storeCreatedUnderscoreat :: UTCTime -- ^ 
  , storeUpdatedUnderscoreat :: UTCTime -- ^ 
  , storeDeletedUnderscoreat :: Maybe UTCTime -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Store where
  parseJSON = genericParseJSON optionsStore
instance ToJSON Store where
  toJSON = genericToJSON optionsStore

optionsStore :: Options
optionsStore =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("storeId", )
      , ("storeName", )
      , ("storeCreatedUnderscoreat", )
      , ("storeUpdatedUnderscoreat", )
      , ("storeDeletedUnderscoreat", )
      ]


-- | 
data Tuple = Tuple
  { tupleKey :: TupleKey -- ^ 
  , tupleTimestamp :: UTCTime -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Tuple where
  parseJSON = genericParseJSON optionsTuple
instance ToJSON Tuple where
  toJSON = genericToJSON optionsTuple

optionsTuple :: Options
optionsTuple =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("tupleKey", )
      , ("tupleTimestamp", )
      ]


-- | 
data TupleChange = TupleChange
  { tupleChangeTupleUnderscorekey :: TupleKey -- ^ 
  , tupleChangeOperation :: TupleOperation -- ^ 
  , tupleChangeTimestamp :: UTCTime -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON TupleChange where
  parseJSON = genericParseJSON optionsTupleChange
instance ToJSON TupleChange where
  toJSON = genericToJSON optionsTupleChange

optionsTupleChange :: Options
optionsTupleChange =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("tupleChangeTupleUnderscorekey", )
      , ("tupleChangeOperation", )
      , ("tupleChangeTimestamp", )
      ]


-- | 
data TupleKey = TupleKey
  { tupleKeyUser :: Text -- ^ 
  , tupleKeyRelation :: Text -- ^ 
  , tupleKeyObject :: Text -- ^ 
  , tupleKeyCondition :: Maybe RelationshipCondition -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON TupleKey where
  parseJSON = genericParseJSON optionsTupleKey
instance ToJSON TupleKey where
  toJSON = genericToJSON optionsTupleKey

optionsTupleKey :: Options
optionsTupleKey =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("tupleKeyUser", )
      , ("tupleKeyRelation", )
      , ("tupleKeyObject", )
      , ("tupleKeyCondition", )
      ]


-- | 
data TupleKeyWithoutCondition = TupleKeyWithoutCondition
  { tupleKeyWithoutConditionUser :: Text -- ^ 
  , tupleKeyWithoutConditionRelation :: Text -- ^ 
  , tupleKeyWithoutConditionObject :: Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON TupleKeyWithoutCondition where
  parseJSON = genericParseJSON optionsTupleKeyWithoutCondition
instance ToJSON TupleKeyWithoutCondition where
  toJSON = genericToJSON optionsTupleKeyWithoutCondition

optionsTupleKeyWithoutCondition :: Options
optionsTupleKeyWithoutCondition =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("tupleKeyWithoutConditionUser", )
      , ("tupleKeyWithoutConditionRelation", )
      , ("tupleKeyWithoutConditionObject", )
      ]


-- | 
data TupleOperation = TupleOperation
  { 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON TupleOperation where
  parseJSON = genericParseJSON optionsTupleOperation
instance ToJSON TupleOperation where
  toJSON = genericToJSON optionsTupleOperation

optionsTupleOperation :: Options
optionsTupleOperation =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ 
      ]


-- | 
data TupleToUserset = TupleToUserset
  { tupleToUsersetTupleset :: ObjectRelation -- ^ 
  , tupleToUsersetComputedUserset :: ObjectRelation -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON TupleToUserset where
  parseJSON = genericParseJSON optionsTupleToUserset
instance ToJSON TupleToUserset where
  toJSON = genericToJSON optionsTupleToUserset

optionsTupleToUserset :: Options
optionsTupleToUserset =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("tupleToUsersetTupleset", )
      , ("tupleToUsersetComputedUserset", )
      ]


-- | 
data TypeDefinition = TypeDefinition
  { typeDefinitionType :: Text -- ^ 
  , typeDefinitionRelations :: Maybe (Map.Map String Userset) -- ^ 
  , typeDefinitionMetadata :: Maybe Metadata -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON TypeDefinition where
  parseJSON = genericParseJSON optionsTypeDefinition
instance ToJSON TypeDefinition where
  toJSON = genericToJSON optionsTypeDefinition

optionsTypeDefinition :: Options
optionsTypeDefinition =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("typeDefinitionType", )
      , ("typeDefinitionRelations", )
      , ("typeDefinitionMetadata", )
      ]


-- | 
data TypeName = TypeName
  { 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON TypeName where
  parseJSON = genericParseJSON optionsTypeName
instance ToJSON TypeName where
  toJSON = genericToJSON optionsTypeName

optionsTypeName :: Options
optionsTypeName =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ 
      ]


-- | Type bound public access.  Normally represented using the &#x60;&lt;type&gt;:*&#x60; syntax  &#x60;employee:*&#x60; represents every object of type &#x60;employee&#x60;, including those not currently present in the system  See https://openfga.dev/docs/concepts#what-is-type-bound-public-access
data TypedWildcard = TypedWildcard
  { typedWildcardType :: Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON TypedWildcard where
  parseJSON = genericParseJSON optionsTypedWildcard
instance ToJSON TypedWildcard where
  toJSON = genericToJSON optionsTypedWildcard

optionsTypedWildcard :: Options
optionsTypedWildcard =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("typedWildcardType", )
      ]


-- | 
data UnauthenticatedResponse = UnauthenticatedResponse
  { unauthenticatedResponseCode :: Maybe ErrorCode -- ^ 
  , unauthenticatedResponseMessage :: Maybe Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON UnauthenticatedResponse where
  parseJSON = genericParseJSON optionsUnauthenticatedResponse
instance ToJSON UnauthenticatedResponse where
  toJSON = genericToJSON optionsUnauthenticatedResponse

optionsUnauthenticatedResponse :: Options
optionsUnauthenticatedResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("unauthenticatedResponseCode", )
      , ("unauthenticatedResponseMessage", )
      ]


-- | 
data UnprocessableContentErrorCode = UnprocessableContentErrorCode
  { 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON UnprocessableContentErrorCode where
  parseJSON = genericParseJSON optionsUnprocessableContentErrorCode
instance ToJSON UnprocessableContentErrorCode where
  toJSON = genericToJSON optionsUnprocessableContentErrorCode

optionsUnprocessableContentErrorCode :: Options
optionsUnprocessableContentErrorCode =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ 
      ]


-- | 
data UnprocessableContentMessageResponse = UnprocessableContentMessageResponse
  { unprocessableContentMessageResponseCode :: Maybe UnprocessableContentErrorCode -- ^ 
  , unprocessableContentMessageResponseMessage :: Maybe Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON UnprocessableContentMessageResponse where
  parseJSON = genericParseJSON optionsUnprocessableContentMessageResponse
instance ToJSON UnprocessableContentMessageResponse where
  toJSON = genericToJSON optionsUnprocessableContentMessageResponse

optionsUnprocessableContentMessageResponse :: Options
optionsUnprocessableContentMessageResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("unprocessableContentMessageResponseCode", )
      , ("unprocessableContentMessageResponseMessage", )
      ]


-- | User.  Represents any possible value for a user (subject or principal). Can be a: - Specific user object e.g.: &#39;user:will&#39;, &#39;folder:marketing&#39;, &#39;org:contoso&#39;, ...) - Specific userset (e.g. &#39;group:engineering#member&#39;) - Public-typed wildcard (e.g. &#39;user:*&#39;)  See https://openfga.dev/docs/concepts#what-is-a-user
data User = User
  { userObject :: Maybe FgaObject -- ^ 
  , userUserset :: Maybe UsersetUser -- ^ 
  , userWildcard :: Maybe TypedWildcard -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON User where
  parseJSON = genericParseJSON optionsUser
instance ToJSON User where
  toJSON = genericToJSON optionsUser

optionsUser :: Options
optionsUser =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("userObject", )
      , ("userUserset", )
      , ("userWildcard", )
      ]


-- | 
data UserTypeFilter = UserTypeFilter
  { userTypeFilterType :: Text -- ^ 
  , userTypeFilterRelation :: Maybe Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON UserTypeFilter where
  parseJSON = genericParseJSON optionsUserTypeFilter
instance ToJSON UserTypeFilter where
  toJSON = genericToJSON optionsUserTypeFilter

optionsUserTypeFilter :: Options
optionsUserTypeFilter =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("userTypeFilterType", )
      , ("userTypeFilterRelation", )
      ]


-- | 
data Users = Users
  { usersUsers :: [Text] -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Users where
  parseJSON = genericParseJSON optionsUsers
instance ToJSON Users where
  toJSON = genericToJSON optionsUsers

optionsUsers :: Options
optionsUsers =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("usersUsers", )
      ]


-- | 
data Userset = Userset
  { usersetThis :: Maybe Value -- ^ A DirectUserset is a sentinel message for referencing the direct members specified by an object/relation mapping.
  , usersetComputedUserset :: Maybe ObjectRelation -- ^ 
  , usersetTupleToUserset :: Maybe TupleToUserset -- ^ 
  , usersetUnion :: Maybe Usersets -- ^ 
  , usersetIntersection :: Maybe Usersets -- ^ 
  , usersetDifference :: Maybe Difference -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Userset where
  parseJSON = genericParseJSON optionsUserset
instance ToJSON Userset where
  toJSON = genericToJSON optionsUserset

optionsUserset :: Options
optionsUserset =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("usersetThis", )
      , ("usersetComputedUserset", )
      , ("usersetTupleToUserset", )
      , ("usersetUnion", )
      , ("usersetIntersection", )
      , ("usersetDifference", )
      ]


-- | A UsersetTree contains the result of an Expansion.
data UsersetTree = UsersetTree
  { usersetTreeRoot :: Maybe Node -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON UsersetTree where
  parseJSON = genericParseJSON optionsUsersetTree
instance ToJSON UsersetTree where
  toJSON = genericToJSON optionsUsersetTree

optionsUsersetTree :: Options
optionsUsersetTree =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("usersetTreeRoot", )
      ]


-- | 
data UsersetTreeDifference = UsersetTreeDifference
  { usersetTreeDifferenceBase :: Node -- ^ 
  , usersetTreeDifferenceSubtract :: Node -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON UsersetTreeDifference where
  parseJSON = genericParseJSON optionsUsersetTreeDifference
instance ToJSON UsersetTreeDifference where
  toJSON = genericToJSON optionsUsersetTreeDifference

optionsUsersetTreeDifference :: Options
optionsUsersetTreeDifference =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("usersetTreeDifferenceBase", )
      , ("usersetTreeDifferenceSubtract", )
      ]


-- | 
data UsersetTreeTupleToUserset = UsersetTreeTupleToUserset
  { usersetTreeTupleToUsersetTupleset :: Text -- ^ 
  , usersetTreeTupleToUsersetComputed :: [Computed] -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON UsersetTreeTupleToUserset where
  parseJSON = genericParseJSON optionsUsersetTreeTupleToUserset
instance ToJSON UsersetTreeTupleToUserset where
  toJSON = genericToJSON optionsUsersetTreeTupleToUserset

optionsUsersetTreeTupleToUserset :: Options
optionsUsersetTreeTupleToUserset =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("usersetTreeTupleToUsersetTupleset", )
      , ("usersetTreeTupleToUsersetComputed", )
      ]


-- | Userset.  A set or group of users, represented in the &#x60;&lt;type&gt;:&lt;id&gt;#&lt;relation&gt;&#x60; format  &#x60;group:fga#member&#x60; represents all members of group FGA, not to be confused by &#x60;group:fga&#x60; which represents the group itself as a specific object.  See: https://openfga.dev/docs/modeling/building-blocks/usersets#what-is-a-userset
data UsersetUser = UsersetUser
  { usersetUserType :: Text -- ^ 
  , usersetUserId :: Text -- ^ 
  , usersetUserRelation :: Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON UsersetUser where
  parseJSON = genericParseJSON optionsUsersetUser
instance ToJSON UsersetUser where
  toJSON = genericToJSON optionsUsersetUser

optionsUsersetUser :: Options
optionsUsersetUser =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("usersetUserType", )
      , ("usersetUserId", )
      , ("usersetUserRelation", )
      ]


-- | 
data Usersets = Usersets
  { usersetsChild :: [Userset] -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON Usersets where
  parseJSON = genericParseJSON optionsUsersets
instance ToJSON Usersets where
  toJSON = genericToJSON optionsUsersets

optionsUsersets :: Options
optionsUsersets =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("usersetsChild", )
      ]


-- | 
data ValidationErrorMessageResponse = ValidationErrorMessageResponse
  { validationErrorMessageResponseCode :: Maybe ErrorCode -- ^ 
  , validationErrorMessageResponseMessage :: Maybe Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON ValidationErrorMessageResponse where
  parseJSON = genericParseJSON optionsValidationErrorMessageResponse
instance ToJSON ValidationErrorMessageResponse where
  toJSON = genericToJSON optionsValidationErrorMessageResponse

optionsValidationErrorMessageResponse :: Options
optionsValidationErrorMessageResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("validationErrorMessageResponseCode", )
      , ("validationErrorMessageResponseMessage", )
      ]


-- | 
data WriteAssertionsRequest = WriteAssertionsRequest
  { writeAssertionsRequestAssertions :: [Assertion] -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON WriteAssertionsRequest where
  parseJSON = genericParseJSON optionsWriteAssertionsRequest
instance ToJSON WriteAssertionsRequest where
  toJSON = genericToJSON optionsWriteAssertionsRequest

optionsWriteAssertionsRequest :: Options
optionsWriteAssertionsRequest =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("writeAssertionsRequestAssertions", )
      ]


-- | 
data WriteAuthorizationModelRequest = WriteAuthorizationModelRequest
  { writeAuthorizationModelRequestTypeUnderscoredefinitions :: [TypeDefinition] -- ^ 
  , writeAuthorizationModelRequestSchemaUnderscoreversion :: Text -- ^ 
  , writeAuthorizationModelRequestConditions :: Maybe (Map.Map String Condition) -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON WriteAuthorizationModelRequest where
  parseJSON = genericParseJSON optionsWriteAuthorizationModelRequest
instance ToJSON WriteAuthorizationModelRequest where
  toJSON = genericToJSON optionsWriteAuthorizationModelRequest

optionsWriteAuthorizationModelRequest :: Options
optionsWriteAuthorizationModelRequest =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("writeAuthorizationModelRequestTypeUnderscoredefinitions", )
      , ("writeAuthorizationModelRequestSchemaUnderscoreversion", )
      , ("writeAuthorizationModelRequestConditions", )
      ]


-- | 
data WriteAuthorizationModelResponse = WriteAuthorizationModelResponse
  { writeAuthorizationModelResponseAuthorizationUnderscoremodelUnderscoreid :: Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON WriteAuthorizationModelResponse where
  parseJSON = genericParseJSON optionsWriteAuthorizationModelResponse
instance ToJSON WriteAuthorizationModelResponse where
  toJSON = genericToJSON optionsWriteAuthorizationModelResponse

optionsWriteAuthorizationModelResponse :: Options
optionsWriteAuthorizationModelResponse =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("writeAuthorizationModelResponseAuthorizationUnderscoremodelUnderscoreid", )
      ]


-- | 
data WriteRequest = WriteRequest
  { writeRequestWrites :: Maybe WriteRequestWrites -- ^ 
  , writeRequestDeletes :: Maybe WriteRequestDeletes -- ^ 
  , writeRequestAuthorizationUnderscoremodelUnderscoreid :: Maybe Text -- ^ 
  } deriving (Show, Eq, Generic, Data)

instance FromJSON WriteRequest where
  parseJSON = genericParseJSON optionsWriteRequest
instance ToJSON WriteRequest where
  toJSON = genericToJSON optionsWriteRequest

optionsWriteRequest :: Options
optionsWriteRequest =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("writeRequestWrites", )
      , ("writeRequestDeletes", )
      , ("writeRequestAuthorizationUnderscoremodelUnderscoreid", )
      ]


-- | 
data WriteRequestDeletes = WriteRequestDeletes
  { writeRequestDeletesTupleUnderscorekeys :: [TupleKeyWithoutCondition] -- ^ 
  , writeRequestDeletesOnUnderscoremissing :: Maybe Text -- ^ On 'error', the API returns an error when deleting a tuple that does not exist. On 'ignore', deletes of non-existent tuples are treated as no-ops.
  } deriving (Show, Eq, Generic, Data)

instance FromJSON WriteRequestDeletes where
  parseJSON = genericParseJSON optionsWriteRequestDeletes
instance ToJSON WriteRequestDeletes where
  toJSON = genericToJSON optionsWriteRequestDeletes

optionsWriteRequestDeletes :: Options
optionsWriteRequestDeletes =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("writeRequestDeletesTupleUnderscorekeys", )
      , ("writeRequestDeletesOnUnderscoremissing", )
      ]


-- | 
data WriteRequestWrites = WriteRequestWrites
  { writeRequestWritesTupleUnderscorekeys :: [TupleKey] -- ^ 
  , writeRequestWritesOnUnderscoreduplicate :: Maybe Text -- ^ On 'error' ( or unspecified ), the API returns an error if an identical tuple already exists. On 'ignore', identical writes are treated as no-ops (matching on user, relation, object, and RelationshipCondition).
  } deriving (Show, Eq, Generic, Data)

instance FromJSON WriteRequestWrites where
  parseJSON = genericParseJSON optionsWriteRequestWrites
instance ToJSON WriteRequestWrites where
  toJSON = genericToJSON optionsWriteRequestWrites

optionsWriteRequestWrites :: Options
optionsWriteRequestWrites =
  defaultOptions
    { omitNothingFields  = True
    , fieldLabelModifier = \s -> fromMaybe ("did not find JSON field name for " ++ show s) $ lookup s table
    }
  where
    table =
      [ ("writeRequestWritesTupleUnderscorekeys", )
      , ("writeRequestWritesOnUnderscoreduplicate", )
      ]

