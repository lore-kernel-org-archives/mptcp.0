Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874719;
	b=fWqTuqfQHqilYEjsV4x591S0cawwYzj3hTCILwUWhy5LZSjLuSuZmxNeZGBauA9JWvY9
	 w40YOeSd2T7tsrefdNsO/Doq1c2wM2NAMsYt+caqcjisETOcZH180pgYtafi03lyM+HjR
	 8Kqd+M6IRvEwgEp5WuDDEZK3p2uxlJoj4M3zSXLg+jOtjWHKTNU02PKxOuwsLJO7Mt37H
	 2f5AFWR1eCf1bfxA94kfsYFw7siX1V6fZBbo1aLY6m61EkmjkzYY67olTyAvOfAfWdGxJ
	 gu+qxB73E7lKx3NfDCM1DEuBK7H05SEh6Sazuo18oImnW6OhQ3zk6vaHIK2KSt7LJbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874719;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hLFCLRjvRzEf5FuqLNIV4TYUoIEDVthmU2vU8W/l5ns=;
	b=JZI/tRVypIYIZZo9MK+JIcm+JJIw7wvCQnpaho4/P8t2ZpxE6CYc3ScnxlfjSK6KHOo7
	 q5tlJ2yw3mGVK7SnAt97HxpomYFj4y6wW/bMD+ZoIG2w9DfsNHiLeGCr8Zogqb/0dYS7e
	 aqO1klbJ1NZkI4C/aSzLsXBMnppoqTvzyb8jWq+wTBt6h/rX4AKGSmSzEIPZqh/gIe5jy
	 2NhW3AZoewItH+Jm5Y3FEcMMFKnerhpRNXD2Fw6c9y/BOaCvN7wrVYf/ZpOVeVEoRKGAA
	 +j8q3xAOpjV5j65vNsMYuBKddytOq+jnMW1qWj8Zpngh+DSd8ozJJ3WCk/lG2zxOJQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWU0aAyJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA19A6081BB3
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 17:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWU0aAyJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 735A41F00AE7;
	Mon, 21 Dec 2026 17:38:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874719;
	bh=hLFCLRjvRzEf5FuqLNIV4TYUoIEDVthmU2vU8W/l5ns=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HWU0aAyJdFWx6kCMw4ywMTESAlvO2kcvo3H0zc2UMtEKx1cBYW2sRqA5K+UY1FR0O
	 wBfZQvZ7thq8x3WLgXbDKVvg7ccbN9O/fI0wZ0MghCJoD5oK4SmOuxCe9YSq+X1sNZ
	 8s3/tfiNPbEsWeNfKitkwkN+ldxRYgZyTwzB1HAv3v8Nvti1OmIFxhxzoVmnPNI17N
	 aGXCO4sLoS5wXmeXqB0AY9bFeBIiVf7stLRAS7tqXAEr7DQ8ay5TxJsAfwvpFNLbpv
	 4lKUdafbeyHMnCoHrbR7b3VJu6plRc5JWXao2NJqIcPt8Nvjf19S96CCpI6Epd9r0Q
	 5jBPxM4+IiT/A==
Message-ID: <sashiko-outbox-282149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v7 3/3] mptcp: options: reset parsing in case
 of invalidity
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261221-mptcp-mib-inval-opt-v7-3-486072fc1958@kernel.org>
References: <20261221-mptcp-mib-inval-opt-v7-0-486072fc1958@kernel.org>
 <20261221-mptcp-mib-inval-opt-v7-3-486072fc1958@kernel.org>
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
Date: Mon, 21 Dec 2026 17:38:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: unvalidated and order-dependent DSS with MP_CAPABLE ACK
--

commit 50ee06853d4009a90397f128630ca744af7aa7fa
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: options: reset parsing in case of invalidity

This commit changes mptcp_parse_option() to return a boolean indicating
whether an MPTCP option was valid, and updates mptcp_get_options() to clear
mp_opt->status and stop parsing when an invalid option is found.

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index 0243586c541f2..2d7fb820938f7 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c

[ ... ]

> @@ -485,9 +480,12 @@ void mptcp_get_options(const struct sock *sk, const =
struct sk_buff *skb,
>  				return;
>  			if (opsize > length)
>  				return;	/* don't parse partial options */
> -			if (opcode =3D=3D TCPOPT_MPTCP)
> -				mptcp_parse_option(sk, skb, ptr, opsize,
> -						   mp_opt);
> +			if (opcode =3D=3D TCPOPT_MPTCP &&
> +			    !mptcp_parse_option(sk, skb, ptr, opsize, mp_opt)) {
> +				/* invalid option, drop previously parsed opt */
> +				*(u32 *)&mp_opt->status =3D 0;
> +				return;
> +			}
>  			ptr +=3D opsize - 2;
>  			length -=3D opsize;
>  		}

[Severity: Low]
Can a malformed DSS option placed after an MP_CAPABLE ACK bypass
MPTCP_MIB_OPTINVALID and the mp_opt->status reset here?

In mptcp_parse_option(), the MPTCPOPT_DSS case breaks early and returns true
when OPTION_MPTCP_MPC_ACK is set, before validating opsize against
TCPOLEN_MPTCP_DSS_BASE or expected_opsize:

net/mptcp/options.c:mptcp_parse_option() {
    ...
	case MPTCPOPT_DSS:
		/* valid, but ignored: e.g. 3rd ACK from multipath-tcp.org */
		if (mp_opt->suboptions & OPTION_MPTCP_MPC_ACK)
			break;
    ...
}

A truncated or size-mismatched DSS option after MP_CAPABLE ACK therefore
returns true without incrementing MPTCP_MIB_OPTINVALID or clearing
mp_opt->status, leaving the MP_CAPABLE ACK accepted.

In the reverse order, a valid DSS before MP_CAPABLE ACK fails the
OPTION_MPTCP_MPC_ACK combination check in mptcp_parse_option().
mptcp_get_options() then wipes mp_opt->status and drops both options,
falling back to plain TCP even though the reverse order is accepted.

Validating DSS length before ignoring it (as done for unsupported ADD_ADDR
IPv6 and RM_ADDR options) and allowing OPTION_MPTCP_DSS alongside
OPTION_MPTCP_MPC_ACK would avoid the bypass and the order dependence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-mptcp-mib-=
inval-opt-v7-0-486072fc1958@kernel.org?part=3D3
