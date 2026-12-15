Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359129;
	b=LWCQIgGvCexxAJVWC9vWkbf7nTpQ0GiRl8mDETzFT/uqx8MyryV85CHawIzq11gMFpSm
	 9II6Qh7VdMM2efBPyeWlqht4u0mweoNCnjHjJ1bzFsV0HcJmYVVaLwDLQ70pCM/MEKoU+
	 wV/9ROPFrgO7ZlcavrWmrOhbLVW9WAu9i15Smd1Wcdh/tHneeGDwYlKzD9oyEYE7b4qXv
	 3bDxKz2YjZbE/n693k5mClsgkVk4EzurnCWlDD7RcFQRC6vxFJZqiCMK/Lw0TFupgMb78
	 STTx3nZCRp/PgNmfYR/M+TXchq55NqXJEIzBzx3kg9X6Jlra3RlDo1KzOFOKiOxOj5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2GZMS1mj9f3N6MFp08Sw2CMGmlpiFp7cg6na4UOnv8U=;
	b=3H+o1RqYPJkGiIQnLWSIL7/DS6BEqQJ6qz/Gim8btAXNUxXeyC7ETdWXiCmZ5FZIPURk
	 5sQrLFuMFipnxtPtfaqwfZ2aZnPG5Mxji10B3niSLi+ktL2gW4UjC1YFA8QPNEypeTMLK
	 bj4GKj4pAxrgEtm8uslcJhmJtFkPB6q0G+Oak3LzLJZ4cqi4U+8OyLRilgU/sUnT+v631
	 xDkq1nZg8BUGQl2fGJeq7nH+WiEARISGXQ7JWrIvWM5NPTnwyXvA2FsuaDGalAKZzz8gu
	 rA8EGR2wPH3fPHAIEXXeGxoR5HqwTX+cXTa8B2z9KuxnUorslS2eoFHNgMmR7DczsEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsKVRHp4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F063E606A31D
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 18:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TsKVRHp4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C64F1F00936;
	Tue, 15 Dec 2026 18:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359128;
	bh=2GZMS1mj9f3N6MFp08Sw2CMGmlpiFp7cg6na4UOnv8U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TsKVRHp4a1XYc68mAnrLQIlyQrkM1jij8JXaqP9d1Hq1EqXMVjCfsQNr7pRrVZ94N
	 7bUx+LL4ekMYK2xlCUs2J4LeyABnZ8b6EUd6xl6EblAuIPsiZ3Wq0yzFHTpAr5TD6N
	 XVc9JniVr75BJHEZZyM/ONYUOMPWcxXLupi9oVEkp8J6SoSO4ObPIJDpRvlra45Csa
	 3eeUAa7KVOvYD9osWFHeJjfC8M3swh049W69+qIYl/1RT0B5P3ra92PRrpK0Pq59XB
	 fkGBrGvVI4Z+esxEoMfrnV0Gnmc+e92GuiShv4rH+bm4eT80/CKXdXrrGP8xPAlv+d
	 cmSsV1WXx3i0Q==
Message-ID: <sashiko-outbox-271231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v4 2/3] mptcp: options: track invalid
 suboptions
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261215-mptcp-mib-inval-opt-v4-2-4ed301edbdd9@kernel.org>
References: <20261215-mptcp-mib-inval-opt-v4-0-4ed301edbdd9@kernel.org>
 <20261215-mptcp-mib-inval-opt-v4-2-4ed301edbdd9@kernel.org>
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
Date: Tue, 15 Dec 2026 18:25:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: mptcp_parse_option() counts valid RM_ADDR over 8 IDs
  as OptInvalid
- [Low] mptcp: mptcp_get_options() misses OptInvalid on truncated or
  silly options
--

commit b227d7a499fb4503c4c7933c7252d5e279e59979
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: options: track invalid suboptions

This commit adds the MPTCP_MIB_OPTINVALID ("OptInvalid") MIB counter and
passes the socket to mptcp_get_options() and mptcp_parse_option() to
count invalid MPTCP option combinations, sizes, and unexpected MP_TCPRST
options.

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index 69b6c421669e2..18e5809938523 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c

[ ... ]

> @@ -343,11 +351,11 @@ static void mptcp_parse_option(const struct sk_buff=
 *skb,
>  					    OPTION_MPTCP_DSS |
>  					    OPTION_MPTCP_ADD_ADDR |
>  					    OPTION_MPTCP_PRIO)) !=3D 0)
> -			break;
> +			goto invalid;
> =20
>  		if (opsize < TCPOLEN_MPTCP_RM_ADDR_BASE + 1 ||
>  		    opsize > TCPOLEN_MPTCP_RM_ADDR_BASE + MPTCP_RM_IDS_MAX)
> -			break;
> +			goto invalid;

[Severity: Medium]
Should an RM_ADDR option with more than MPTCP_RM_IDS_MAX (8) Address IDs
increment MPTCP_MIB_OPTINVALID?

RFC 8684 Section 3.4.2 allows up to 37 Address IDs in one RM_ADDR option,
while MPTCP_RM_IDS_MAX is an internal limit on struct mptcp_rm_list.
Elsewhere in mptcp_pm_rm_addr_received(), exceeding this limit is counted
as MPTCP_MIB_RMADDRDROP rather than an invalid option.

Counting opsize > TCPOLEN_MPTCP_RM_ADDR_BASE + MPTCP_RM_IDS_MAX as invalid
misclassifies compliant peers.  With commit "mptcp: options: reset parsing
in case of invalidity", it also discards valid sibling options like DSS on
the same packet, causing spurious fallback or subflow reset.

Splitting the upper-bound check to break instead of jumping to invalid
would keep valid-but-unsupported RM_ADDR options out of OptInvalid.

[ ... ]

> @@ -465,7 +479,8 @@ void mptcp_get_options(const struct sk_buff *skb,
>  			if (opsize > length)
>  				return;	/* don't parse partial options */
>  			if (opcode =3D=3D TCPOPT_MPTCP)
> -				mptcp_parse_option(skb, ptr, opsize, mp_opt);
> +				mptcp_parse_option(sk, skb, ptr, opsize,
> +						   mp_opt);
>  			ptr +=3D opsize - 2;
>  			length -=3D opsize;
>  		}

[Severity: Low]
Does mptcp_get_options() miss incrementing MPTCP_MIB_OPTINVALID for
truncated or silly TCPOPT_MPTCP options?

tcp_parse_options() returns early without dropping packets when
length < 2, opsize < 2, or opsize > length, so they still reach
mptcp_get_options().  Because the early returns here happen before
checking opcode =3D=3D TCPOPT_MPTCP, those packets skip mptcp_parse_option(=
).

As a result, a 2-byte MPTCP option is counted as OptInvalid, whereas a
truncated or silly one (length < 2, opsize < 2, or opsize > length) is
silently ignored.  With commit "mptcp: options: reset parsing in case of
invalidity", these returns also skip resetting mp_opt->status.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-mptcp-mib-=
inval-opt-v4-0-4ed301edbdd9@kernel.org?part=3D2
