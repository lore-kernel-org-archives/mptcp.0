Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764641;
	b=CBV1fcKsYewuLh0ZkBNY/oDNx6zNsanwmbQkgRISpxpXT7rXtHh7lY98zE+oIqPR2OpN
	 DaD+x4niSeFkTTOe2cO3t78Q9HpqtcdTbJRkbzEZ5/6AQuC8NpNI4GOtLG2VNMRGoT6KZ
	 3Nfef0w/bqBeQYPwp4Jul5CgF/nkAMPqJTrSn+hCjeBZjo9jvbVGc0hAsgUkr1sTdzcWH
	 Vh7MvU+2vni3z9EtO7EMOKl0DVSTuR8+42O3coQHRFJ/2stOkGtIbVjmHc8DmbfTzf54N
	 OnfLCHC5VsNIcl2F3xQQp73cZngEs1Oa3CLlCSBSwzwJUl/zu9ICyk3MuQqtiq9e2TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RoC6d92fjJ7auGmrPY/pnGT22VbYBD7fcYCFB8+J28o=;
	b=oz7kg5Xc3cPW47s1Rf3w4pgjIio2kTKDxsp9bJWhzJ/EPVkolPjGay7wjDWUxGOSUvNk
	 uDjUnh0hHpgk/pJD5KowmHd+Rm0fIDf+bKSvu6oUK+n4ZLdKNcW41QTg28ZhISyQdLypB
	 3B6zLbiCBcYId+SMghCUEW+YCd7sIY2zJIRRQokVAPlOUkL3V8n++t5q6N++vbdaAV8OJ
	 POPlAE+dO5fElk7njmLVjjPkMgjZoXpO+xn2yF4440d8PsGgRSf5vgxOoAiISTquXzw+v
	 /J0viLRk1K9Ac+jiZgjGb8M3ePq04HIT5leR+My/Xsrlpz8uNbJ6BpfDCead+EgxWkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAV4lp+e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9507606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAV4lp+e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500B61F000D9;
	Sun, 20 Dec 2026 11:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764641;
	bh=RoC6d92fjJ7auGmrPY/pnGT22VbYBD7fcYCFB8+J28o=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QAV4lp+e/kcR2Zyd7xk6wAEWEpUq17Lagf5wYtSkD+INWzkUVFcGIcvosFH2KzqDM
	 tToOonsFwWQ5QEGH+uQHd4ePD5V3qztbyeQ7dbAfhOTcIU6THI0ISZHYalXQ3DHmVB
	 fbm9e6jA19dzEe0GoVoEzM0mAorC8UkHWtanLAW9aGL4cFpk5B29erSQzKl8hWTcG9
	 aRJYLkE4NMi2cClfOYWPFdTudfSTUrtEAe3MMniZYSLu8GgiRffZtlwtvYFRWjNUoc
	 Kb8WegOAoPdN9bZ6oMzn1FxeUtuOYhLgdOLgrXf0j1c09l6h5PNHnKvDw3+tAcm6Oc
	 9UEFuL3mIiWeg==
Message-ID: <sashiko-outbox-280278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v6 2/3] mptcp: options: track invalid
 suboptions
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261220-mptcp-mib-inval-opt-v6-2-3237397e8bf6@kernel.org>
References: <20261220-mptcp-mib-inval-opt-v6-0-3237397e8bf6@kernel.org>
 <20261220-mptcp-mib-inval-opt-v6-2-3237397e8bf6@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 11:04:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: asymmetric MP_CAPABLE+DSS handling skips DSS length
  validation
--

commit 97c0583989470d62ffd24e9b8d11161b0cedc454
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: options: track invalid suboptions

This commit adds the OptInvalid MIB counter and increments it in
mptcp_parse_option() when receiving invalid MPTCP suboption sizes,
unexpected suboption combinations, or MP_TCPRST outside a TCP RST.

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index 69b6c421669e2..0243586c541f2 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c

[ ... ]

> @@ -58,9 +58,9 @@ static void mptcp_parse_option(const struct sk_buff *sk=
b,
>  		/* Only the MPC + ACK can be used with a RM_ADDR */
>  		if (subopt =3D=3D OPTION_MPTCP_MPC_ACK) {
>  			if ((mp_opt->suboptions & ~OPTION_MPTCP_RM_ADDR) !=3D 0)
> -				break;
> +				goto invalid;
>  		} else if (mp_opt->suboptions !=3D 0) {
> -			break;
> +			goto invalid;
>  		}

[ ... ]

>  	case MPTCPOPT_DSS:
> +		/* valid, but ignored: e.g. 3rd ACK from multipath-tcp.org */
> +		if (mp_opt->suboptions & OPTION_MPTCP_MPC_ACK)
> +			break;
> +
>  		/* Can be used with a restricted number of other options */
>  		if ((mp_opt->suboptions & ~(OPTION_MPTCP_ADD_ADDR |
>  					    OPTION_MPTCP_RM_ADDR |
>  					    OPTION_MPTCP_PRIO |
>  					    OPTION_MPTCP_FASTCLOSE |
>  					    OPTION_MPTCP_FAIL)) !=3D 0)
> -			break;
> +			goto invalid;
> =20
>  		if (opsize < TCPOLEN_MPTCP_DSS_BASE)
> -			break;
> +			goto invalid;

[Severity: Medium]
Should the 3rd-ACK MP_CAPABLE + DSS exemption work regardless of option
order, and still validate the DSS length?

If a peer places DSS before MP_CAPABLE in a 3rd ACK, MPTCPOPT_DSS sets
OPTION_MPTCP_DSS first, and MPTCPOPT_MP_CAPABLE then hits the
(mp_opt->suboptions & ~OPTION_MPTCP_RM_ADDR) check, increments
MPTCP_MIB_OPTINVALID, and drops MP_CAPABLE, causing fallback to plain TCP.

In addition, breaking early on OPTION_MPTCP_MPC_ACK in case MPTCPOPT_DSS
skips both the opsize < TCPOLEN_MPTCP_DSS_BASE check and the
expected_opsize check, so a malformed or truncated DSS option following an
MP_CAPABLE ACK is silently ignored without incrementing
MPTCP_MIB_OPTINVALID.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-mptcp-mib-=
inval-opt-v6-0-3237397e8bf6@kernel.org?part=3D2
