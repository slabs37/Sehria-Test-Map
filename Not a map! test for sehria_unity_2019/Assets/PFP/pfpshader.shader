Shader "Custom/pfpshader"
{
    Properties
    {
        _MainTex00 ("Texture 00", 2D) = "white" {}
        _MainTex01 ("Texture 01", 2D) = "white" {}
        _MainTex02 ("Texture 02", 2D) = "white" {}
        _MainTex03 ("Texture 03", 2D) = "white" {}
        _MainTex04 ("Texture 04", 2D) = "white" {}
        _MainTex05 ("Texture 05", 2D) = "white" {}
        _MainTex06 ("Texture 06", 2D) = "white" {}
        _MainTex07 ("Texture 07", 2D) = "white" {}
        _MainTex08 ("Texture 08", 2D) = "white" {}
        _MainTex09 ("Texture 09", 2D) = "white" {}
        _MainTex10 ("Texture 10", 2D) = "white" {}
        _MainTex11 ("Texture 11", 2D) = "white" {}
        _MainTex12 ("Texture 12", 2D) = "white" {}

        _PicNum ("Pic Number (0-12)", Range(0,12)) = 0

        _Color ("Tint", Color) = (1,1,1,1)
        _Glossiness ("Smoothness", Range(0,1)) = 0.5
        _Metallic ("Metallic", Range(0,1)) = 0.0
        _Emissive ("Emissive", Range(0,1)) = 0.0
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 200
        ColorMask RGB

        CGPROGRAM
        #pragma surface surf Standard fullforwardshadows
        #pragma target 3.0

        sampler2D _MainTex00;
        sampler2D _MainTex01;
        sampler2D _MainTex02;
        sampler2D _MainTex03;
        sampler2D _MainTex04;
        sampler2D _MainTex05;
        sampler2D _MainTex06;
        sampler2D _MainTex07;
        sampler2D _MainTex08;
        sampler2D _MainTex09;
        sampler2D _MainTex10;
        sampler2D _MainTex11;
        sampler2D _MainTex12;

        struct Input
        {
            float2 uv_MainTex00;
        };

        int _PicNum;
        fixed4 _Color;
        half _Glossiness;
        half _Metallic;
        half _Emissive;

        void surf (Input IN, inout SurfaceOutputStandard o)
        {
            fixed4 c;

            if (_PicNum == 0) c = tex2D(_MainTex00, IN.uv_MainTex00);
            else if (_PicNum == 1) c = tex2D(_MainTex01, IN.uv_MainTex00);
            else if (_PicNum == 2) c = tex2D(_MainTex02, IN.uv_MainTex00);
            else if (_PicNum == 3) c = tex2D(_MainTex03, IN.uv_MainTex00);
            else if (_PicNum == 4) c = tex2D(_MainTex04, IN.uv_MainTex00);
            else if (_PicNum == 5) c = tex2D(_MainTex05, IN.uv_MainTex00);
            else if (_PicNum == 6) c = tex2D(_MainTex06, IN.uv_MainTex00);
            else if (_PicNum == 7) c = tex2D(_MainTex07, IN.uv_MainTex00);
            else if (_PicNum == 8) c = tex2D(_MainTex08, IN.uv_MainTex00);
            else if (_PicNum == 9) c = tex2D(_MainTex09, IN.uv_MainTex00);
            else if (_PicNum == 10) c = tex2D(_MainTex10, IN.uv_MainTex00);
            else if (_PicNum == 11) c = tex2D(_MainTex11, IN.uv_MainTex00);
            else c = tex2D(_MainTex12, IN.uv_MainTex00);

            c *= _Color;

            o.Albedo = c.rgb;
            o.Metallic = _Metallic;
            o.Smoothness = _Glossiness;
            o.Emission = _Emissive;
            
            o.Alpha = 0;
        }
        ENDCG
    }
    FallBack "Diffuse"
}
