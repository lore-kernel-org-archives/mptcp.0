Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492817;
	b=fP03eU9iKBoeZXG57ko+GmQr///ZbvThE7DEC9TYNxSLPFY4gbk5ri2bfbE64BhQBzt4
	 SWlTYy6OsC3u0M8TjAuZWKnIiwMzMMrS+3uiPl4HZ5z9hb/lCl+QVtPX0UEopDC2xztPa
	 R1y2DXVFIDW7f0OvKhmyHXlf5sa3cSJIjjMJnKLEQgzu0y/yGjRrNGUqhUeFnqMsdtPUd
	 sZl/V17ihGDZ3/8/08dvr/V8aR7Uxd/TV3PGdauOhJKk8snifwpyk2wpTami/PpbCjrhC
	 BRFfOUd6b5eNBzfEW8zJ47sGGLpOgmXqbMutClY0zjetp5ZMyRWUKFtUCbvDlagi6dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492817;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6vhTrfkJpjiERnhFUm0AT5LuC+xTTc6n0nT5fXVnvL8=;
	b=0CSkLN6vfJ82UPz7EeffDBpnscXGQmR5/h/lIxmN5Sy5stAaUE3TSkGgSsv5Tickaa2+
	 O7uccKL21f9Zs5VnOHgPL5zXkLqINsiGRz+KivGN3UDhMIcbqX5OSl1Yu9+CgTIfZjVVE
	 lGUSHrv/bNzIgtjqWjGcUmEXVFrj6fn3t72WPaDmnRri1cck5PGahuyP9Pp+NUCVqFeq/
	 utBVJsj8T7b5JkcQhL+2vr1OkB8VtcV5JVNAkPD0ISM+EkkvEiJLwXG3nRjOcniaDV9j7
	 saGg9OLDuBj0fQP/uP1ziqRDyD0u31+e5W1o4XPqmpruxBHGSWFl3xi22aJofu0w6Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK7tw1Lf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214B6606A31D
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 07:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK7tw1Lf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB6781F01564;
	Thu, 17 Dec 2026 07:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492817;
	bh=6vhTrfkJpjiERnhFUm0AT5LuC+xTTc6n0nT5fXVnvL8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oK7tw1LfPZviPrDgsQ40v+ax1iJpLMi8/GYnPNcypPl50RhiBoWM7TbejaFAdVMIJ
	 nyuaIw8pT44h48GJw9nYZN+4XvOUYWHPXGeWU+i0Nxvm0vTzSQ64xsQVbYb932/MWU
	 iQ6WQdSP2HgBDIZcFzRS+gD8ayfwzURhW6oi5qN6uFc4NkcBx/KozpTz2nrb6m1xWm
	 SopIOwpZdaxrunTlz/ixAEfe1RNQzndchqd80MRcls28vSkIEaNHvhwly7fQpQMIqB
	 X1MX9Xgzy9+q+nlE4QJ/3aIjnQHhAmLl33OelXJRTPa38NsXacjs7GhJPf7lVyziXG
	 GYeivMtn9YTRA==
Subject:
 Re: [PATCH mptcp-next v4 2/3] mptcp: options: track invalid suboptions
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, yangang@kylinos.cn, kuba@kernel.org
Date: Thu, 17 Dec 2026 07:33:36 +0000
Message-ID: <179749281626.3145.3309735831555891678@kernel.org>
In-Reply-To: <20261215-mptcp-mib-inval-opt-v4-2-4ed301edbdd9@kernel.org>
References: <20261215-mptcp-mib-inval-opt-v4-2-4ed301edbdd9@kernel.org>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In mptcp_parse_option() (net/mptcp/options.c:356-358), this
  patch changes the RM_ADDR length check `opsize >…

--

mptcp: options: track invalid suboptions

This commit adds a new MPTCP_MIB_OPTINVALID counter ("OptInvalid"). It is
incremented in mptcp_parse_option() for unexpected suboption combinations,
invalid sizes, and MP_TCPRST outside a TCP RST. To make that possible, the
socket is now passed down through mptcp_get_options().

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index 69b6c421669e2..18e5809938523 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c

[ ... ]

> @@ -343,11 +351,11 @@ static void mptcp_parse_option(const struct sk_buff *skb,
>  					    OPTION_MPTCP_DSS |
>  					    OPTION_MPTCP_ADD_ADDR |
>  					    OPTION_MPTCP_PRIO)) != 0)
> -			break;
> +			goto invalid;
>  
>  		if (opsize < TCPOLEN_MPTCP_RM_ADDR_BASE + 1 ||
>  		    opsize > TCPOLEN_MPTCP_RM_ADDR_BASE + MPTCP_RM_IDS_MAX)
> -			break;
> +			goto invalid;
                        ^^^^

[Severity: Medium]
Should the upper bound part of this check count as invalid?

RFC 8684 section 3.4.2 defines REMOVE_ADDR as Length = 3 + n. The only
upper limit on n is the TCP option space. The 8 ID limit comes from the
Linux implementation, where it sizes rm_list.ids[]:

include/net/mptcp.h:
#define MPTCP_RM_IDS_MAX	8

The commit message says valid but unsupported cases should not be counted.
For that reason, the IPv6 ADD_ADDR case without CONFIG_MPTCP_IPV6 uses a
plain break.

Would a REMOVE_ADDR with 9 or more IDs from an RFC compliant peer still be
counted in OptInvalid here?

The next patch in the series ("mptcp: options: reset parsing in case of
invalidity") makes this worse. There, the same goto invalid makes
mptcp_get_options() clear all previously parsed suboptions and stop
parsing:

	if (opcode == TCPOPT_MPTCP &&
	    !mptcp_parse_option(sk, skb, ptr, opsize, mp_opt)) {
		/* invalid option, drop previously parsed opt */
		*(u32 *)&mp_opt->status = 0;
		return;
	}

A packet carrying DSS plus a 9-ID REMOVE_ADDR would then lose its DSS ack
and mapping. Before this series, only the RM_ADDR was ignored.

Could such a data skb then hit MAPPING_NODSS in get_mapping_status() and
cause a fallback or a subflow reset?

Should the opsize > TCPOLEN_MPTCP_RM_ADDR_BASE + MPTCP_RM_IDS_MAX case stay
a plain break, like the IPv6 case? Or should the commit message say that
implementation limits are counted too, and rejected after the next patch?

>  
>  		ptr++;
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-mptcp-mib-inval-opt-v4-0-4ed301edbdd9%40kernel.org
