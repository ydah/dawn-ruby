# frozen_string_literal: true

module Dawn
  module Native
    class DawnTogglesDescriptor < FFI::Struct
      layout :chain, WGPU::Native::ChainedStruct,
             :enabled_toggle_count, :size_t,
             :enabled_toggles, :pointer,
             :disabled_toggle_count, :size_t,
             :disabled_toggles, :pointer
    end

    class DawnTextureInternalUsageDescriptor < FFI::Struct
      layout :chain, WGPU::Native::ChainedStruct,
             :internal_usage, :uint64
    end

    class DawnBufferHostMappedPointer < FFI::Struct
      layout :chain, WGPU::Native::ChainedStruct,
             :pointer, :pointer,
             :dispose_callback, :pointer,
             :userdata, :pointer
    end

    class DawnShaderModuleSPIRVOptionsDescriptor < FFI::Struct
      layout :chain, WGPU::Native::ChainedStruct,
             :allow_non_uniform_derivatives, :uint32
    end

    class DawnLimitsTail < FFI::Struct
      layout :max_storage_buffers_in_vertex_stage, :uint32,
             :max_storage_textures_in_vertex_stage, :uint32,
             :max_storage_buffers_in_fragment_stage, :uint32,
             :max_storage_textures_in_fragment_stage, :uint32
    end

    class BindGroupLayoutEntry < FFI::Struct
      layout :next_in_chain, :pointer,
             :binding, :uint32,
             :visibility, :uint64,
             :buffer, WGPU::Native::BufferBindingLayout,
             :sampler, WGPU::Native::SamplerBindingLayout,
             :texture, WGPU::Native::TextureBindingLayout,
             :storage_texture, WGPU::Native::StorageTextureBindingLayout
    end
  end
end
