Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764790;
	b=kXAxBcsM3t44g9cwr2QAO2trv2/E48pu3jeOwrRi/n6CNGDULOt/f4S749J5CQcbwmga
	 m0W6/OK//Gnwy92M2lRjXLup588PAaxfJLj68rZACqSm3ldwdzhRlO/fsa1R54TyAakOi
	 nvP/Ij8fKlk6FqcI7zWIK633FF2rO7vigRK0lWE4T8qTDhv/pDgHWCyP7ea/VB7QRG1DN
	 zIxbXl315GyJ1a2fp2dgtKKBt0EotJNAZ1XGXR6r6deR6l/rgtFKajRjOzkakbMvTNq8X
	 sUtmLmalrn4sVz3y/EHtq1Yx+yYorTpumCOeVx/XWvaUUo62IitCrF/AzmyVCeo4Lxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764790;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TyTCYfPcihKaMDQg4C73aq2+DYVfpK9FWFq8Vc9S+Jo=;
	b=jt21ruxxNsNFOEYmKdHnyTREwSi0Ny0/lC6GaWUk3psVZhLjItah6ISOl14QY6OKoCcT
	 XwxA1UdSUlXSLjJ0XwBwgWxd+1FDq0IX6SRzRbnaZXn9CDRJjUR1JYiY7KYacI8v1l5EF
	 7TLILBliewJvlxZoQR30ka70pgcmSStsTm/C4wahcQXCItT1m+d8zFm0eIwDbzt5X9HkM
	 EjkTx5rkifRkhNKMpsTflgJho4rqOp8mW8O3SWOPN3ohEw1b83ZwYodWqNMFHYnNH30dv
	 G5XphdLWSg2NDWSZbuBoXtgzWF73JQnTtmFkD1ZIqhiTzFnk9B+UCF8Dc5M+O/owJog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7J5HDED;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9264606A325
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7J5HDED
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260BE1F000D9;
	Sun, 20 Dec 2026 11:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764790;
	bh=TyTCYfPcihKaMDQg4C73aq2+DYVfpK9FWFq8Vc9S+Jo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=m7J5HDEDf8KCy5W/Ao7cEshnlU3CBQFv1RA08qs9LrA5HnKaMMXQXRvUD9kSozcFM
	 sTOwQRztPJTOMlKxqS4vgJwI3glxzbaJE3PQX6S5OBTqZFEkJn3ExMB/QymhXYLK3k
	 km8Q9Jl+wUXDGMF02P/whxWQLPV1fyCF1eAqDgNF3VaYLfd19nFAGWzbdyhWLsA2F7
	 ptbp4k3J7b5QBIntemgB2tdVG8uOBdtcETF+2H2TpXbERFWO4xNdcqqSuoWDOrPXNn
	 sjxgMqg8Or8+oUJXlNTTi/dR7GXIQXDsx3iF73NY80xCDbG5dEJRKAjcmV4aW0KFbM
	 azyl7uRXPBD+A==
Message-ID: <sashiko-outbox-280281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v6 3/3] mptcp: options: reset parsing in case
 of invalidity
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261220-mptcp-mib-inval-opt-v6-3-3237397e8bf6@kernel.org>
References: <20261220-mptcp-mib-inval-opt-v6-0-3237397e8bf6@kernel.org>
 <20261220-mptcp-mib-inval-opt-v6-3-3237397e8bf6@kernel.org>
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
Date: Sun, 20 Dec 2026 11:06:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: options: unvalidated and order-dependent DSS with
  MP_CAPABLE ACK
--

commit 5e81bdd1403770094b81a14c1dd29fbc36b3c17d
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: options: reset parsing in case of invalidity

This commit changes mptcp_parse_option() to return false on invalid MPTCP
options and resets mp_opt->status in mptcp_get_options() to drop any
previously parsed options from the same packet.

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
Can a malformed DSS option placed after an MP_CAPABLE ACK still bypass the
status reset here?

In mptcp_parse_option(), the MPTCPOPT_DSS case breaks and returns true
immediately when OPTION_MPTCP_MPC_ACK is already set:

net/mptcp/options.c:mptcp_parse_option() {
    ...
	case MPTCPOPT_DSS:
		/* valid, but ignored: e.g. 3rd ACK from multipath-tcp.org */
		if (mp_opt->suboptions & OPTION_MPTCP_MPC_ACK)
			break;
    ...
}

Because that early break happens before the opsize checks against
TCPOLEN_MPTCP_DSS_BASE and expected_opsize, a truncated or size-mismatched
DSS after an MP_CAPABLE ACK skips MPTCP_MIB_OPTINVALID accounting and leaves
the MP_CAPABLE ACK accepted in mp_opt->status.

In the reverse order (a valid DSS before an MP_CAPABLE ACK), the
MPTCPOPT_MP_CAPABLE case rejects OPTION_MPTCP_DSS because it only allows
OPTION_MPTCP_RM_ADDR, which increments MPTCP_MIB_OPTINVALID and wipes
mp_opt->status, causing fallback to plain TCP even though MP_CAPABLE ACK
followed by DSS is accepted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-mptcp-mib-=
inval-opt-v6-0-3237397e8bf6@kernel.org?part=3D3
