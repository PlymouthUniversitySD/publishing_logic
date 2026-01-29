require File.expand_path(File.join(File.dirname(__FILE__), 'spec_helper'))
require 'general_model_logic'

describe 'Using publishing logic on models with all fields' do
  describe "validations" do
    it "should now allow the published_until to be before the published_at" do
      expect(make_programme(:published_at => 3.days.from_now,
                     :published_until => 2.days.from_now)).not_to be_valid
    end

    it "should allow the published_until to be the same as published_at" do
      expect(make_programme(:published_at => 2.days.from_now,
                     :published_until => 2.days.from_now)).to be_valid
    end

    it "should allow the published_until to be just after published_at" do
      expect(make_programme(:published_at => 2.days.from_now,
                     :published_until => 2.days.from_now + 1.second)).to be_valid
    end

    it "should not allow the published_at to be blank if publishing is enabled" do
      expect(make_programme(:published_at => nil,
                     :publishing_enabled => true)).not_to be_valid
    end

    it "should allow the published_at to be blank if publishing is not enabled" do
      expect(make_programme(:published_at => nil,
                     :publishing_enabled => false)).to be_valid
    end

    it "should ensure that the published_until date is in the future if it exists" do
      expect(make_programme(:published_until => 2.days.ago)).not_to be_valid
    end

    it "should allow the published_until date to be empty" do
      expect(make_programme(:published_until => nil)).to be_valid
    end
  end

  describe "published?" do
    describe "with publishing enabled" do
      it "should be published by default" do
        expect(make_programme(:publishing_enabled => true,
                       :published_at => nil,
                       :published_until => nil)).to be_published
      end

      it "should not be published if the published_at datetime is in the future" do
        expect(make_programme(:publishing_enabled => true,
                       :published_at => 5.seconds.from_now,
                       :published_until => nil)).not_to be_published
      end

      it "should not be published if the published_until datetime is in the past" do
        expect(make_programme(:publishing_enabled => true,
                       :published_at => nil,
                       :published_until => 5.seconds.ago)).not_to be_published
      end
    end
    describe "with publishing disabled" do
      it "should not be published" do
        expect(make_programme(:publishing_enabled => false,
                       :published_at => 1.days.ago,
                       :published_until => 10.days.from_now)).not_to be_published
      end
    end
  end

  describe "published scope" do
    it "should include published objects" do
      programme = make_programme(:publishing_enabled => true)
      expect(Programme.published).to eq([programme])
    end

    it "should not include any unpublished objects" do
      make_programme(:publishing_enabled => false)
      expect(Programme.published).to be_empty
    end

    it "should not include objects with a published_until in the past" do
      make_programme(:publishing_enabled => true,
                     :published_until => 5.seconds.ago)
      expect(Programme.published).to be_empty
    end

    it "should not include objects with a published_at in the future" do
      make_programme(:publishing_enabled => true,
                     :published_at => 5.seconds.from_now)
      expect(Programme.published).to be_empty
    end
  end

  describe 'generally' do
    before do
      @class = Programme
    end

    it_should_behave_like 'a model with publish logic'
  end
end
