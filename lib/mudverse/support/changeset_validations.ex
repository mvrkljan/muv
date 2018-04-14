defmodule Mudverse.Support.ChangesetValidations do
  def validate_type(changeset, valid_types) do
    Ecto.Changeset.validate_change(changeset, :type, fn :type, type ->
      case type in valid_types do
        true -> []
        false -> [type: "Invalid type \"#{type}\" provided"]
      end
    end)
  end
end
