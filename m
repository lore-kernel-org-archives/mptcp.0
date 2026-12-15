Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359155;
	b=OSGXfnOUBGauBUqU8EKTQr5QusOaObINRBes015ZOuIQO9RT4SC3Avu24rqhUZBWDwkN
	 oc55DORL3t7hnnZSzi1Q08GY5divii83DHFuTEBxR0/Jq8TKx3lenGPI6hElMfDkWYchI
	 icLjCmODpZQi9OEHSqg5rEqSspoYv5LwAgx5ldUrdXJvuCVb/m2kllFb6YUaroAaTVg1Q
	 z2E+soNKtz2an3qLAaIZmfs+WME+MqG0cqggKDxRp8i2oSEXx+twpfrvc/k+gfnfnhOvb
	 5tM80dqfVOQnoZXiLrtAc4ylDqErp5g8QhsGI7pR+0cljymv9WzoPAwnjU15wX4KzOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359155;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z+qTJ3SjxfiEn3OqaTeg5D62dsWePQfILswrtk+iI5I=;
	b=meFB/rkZN4tyFCgU98ZGqhGWPLKhrXLTx0XQoOqZn0LRLlAllOw0sGaQPSmIQ7TcR0Bh
	 w8HzHts+ftjHDam/jnWbVcJy0fD0v8PpB13r46INgYUC+3aOwlg1Cy3d43M/9HNbgZ2FP
	 KbyjljpDEwO1d+Tr8mOTLXVyIjph0t/GJI8Tx4Hk73d63HsTNxDwxiTfOQEZQM1FxhQRw
	 mBIDp5ZbOKawJEtWNe83xS4GIoH+yhFiFj46xME6Q/v7jwGgW9qmKsQb5YTgeBR7l3FEP
	 TkLiXwdq+8lVDFssA7yrlUWvlEWy0/UZXJvRobb8Nan4HoWnbfaJNPlAioU0cKK+8cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h92k3/8W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0781C606A31D
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 18:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h92k3/8W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3A5D1F01565;
	Tue, 15 Dec 2026 18:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359154;
	bh=z+qTJ3SjxfiEn3OqaTeg5D62dsWePQfILswrtk+iI5I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=h92k3/8WznenP2wbe5kaOsUaHWDA34oGiHfdng6xmGYzJTrWH9rBONQF8ICrCwW6l
	 g72KlET3DyUEPqBC5Q5rcT18kZGDlv2k7bOg5KCovJjFuYgeOVqpnV+yHqkEpj1PyM
	 SLtBFYtAV2o55OdrnkzagZuhKu2FosQSVaUb9MySlsyb28D3AeoiQS23VrRTGWCqWa
	 tV+bD7sgDKOAsc2ScAGQPMoGXMA2DrLvczvvcqitg8inlY1bNkIYmGRftNMdmiDIdH
	 sD9OD2TpQ99C/gAyYTIS2en0EMIQyH+VymFp81RqHbT9JM8ekdBXNAk3ysJP5lXjwQ
	 2WDIYu+n5w4cg==
Message-ID: <sashiko-outbox-271233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v4 3/3] mptcp: options: reset parsing in case
 of invalidity
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261215-mptcp-mib-inval-opt-v4-3-4ed301edbdd9@kernel.org>
References: <20261215-mptcp-mib-inval-opt-v4-0-4ed301edbdd9@kernel.org>
 <20261215-mptcp-mib-inval-opt-v4-3-4ed301edbdd9@kernel.org>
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
Date: Tue, 15 Dec 2026 18:25:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: wiping prior options on invalid mask breaks valid RFC
  8684 combos
- [Low] mptcp: malformed option length bypasses reset in
  mptcp_get_options()
--

commit a10e1c09b8777892bcadafb5359dc3c1e2ab078a
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: options: reset parsing in case of invalidity

This commit changes mptcp_parse_option() to return a boolean indicating
whether the parsed option was valid.  When it returns false,
mptcp_get_options() clears mp_opt->status and stops parsing further options
in the packet.

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index 18e5809938523..83920a75ee907 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c

[ ... ]

> @@ -478,9 +473,12 @@ void mptcp_get_options(const struct sock *sk, const =
struct sk_buff *skb,
>  				return;
>  			if (opsize > length)
>  				return;	/* don't parse partial options */

[Severity: Low]
Should these early returns (and the length < 2 check above) also clear
mp_opt->status and increment MPTCP_MIB_OPTINVALID when opcode =3D=3D
TCPOPT_MPTCP?

tcp_parse_options() does not drop packets with malformed or truncated
options, so they still reach mptcp_get_options().  Unlike opsize =3D=3D 2 in
mptcp_parse_option(), a trailing TCPOPT_MPTCP option with opsize < 2,
opsize > length, or length < 2 leaves prior options intact and uncounted.

> -			if (opcode =3D=3D TCPOPT_MPTCP)
> -				mptcp_parse_option(sk, skb, ptr, opsize,
> -						   mp_opt);
> +			if (opcode =3D=3D TCPOPT_MPTCP &&
> +			    !mptcp_parse_option(sk, skb, ptr, opsize, mp_opt)) {
> +				/* invalid option, drop previously parsed opt */
> +				*(u32 *)&mp_opt->status =3D 0;
> +				return;
> +			}

[Severity: Medium]
Can clearing mp_opt->status on every goto invalid break valid RFC 8684
option combinations that mptcp_parse_option() cannot represent at once?

Some compatibility masks in mptcp_parse_option() reject legal combinations
that fit in 40 bytes because struct mptcp_options_received only has one slot
per type.  For example, a peer sending DSS with two ADD_ADDR options (such
as an announcement and an echo) hits goto invalid on the second ADD_ADDR.

Previously, only the second ADD_ADDR was ignored and the DSS was preserved.
Now mptcp_get_options() wipes mp_opt->status, so mptcp_incoming_options()
skips attaching SKB_EXT_MPTCP and get_mapping_status() returns
MAPPING_NODSS, causing a fallback to plain TCP or a subflow reset.

Could valid-but-unrepresented combinations break out of the switch instead
of jumping to invalid, like unsupported versions or IPv6 ADD_ADDR when
CONFIG_MPTCP_IPV6 is disabled?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-mptcp-mib-=
inval-opt-v4-0-4ed301edbdd9@kernel.org?part=3D3
