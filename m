Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022612;
	b=B+poHJdMNPgbLYzjZswGhBkesL68AJoNuZ7NzeTX6LGAUBesrk/Azfz54jrXoykmQkgD
	 rLy0LqH+pmiPQX9Fl6j0jcx1zo7VumzE6Vyb7KF2hZg7k2rcGyBMqomQjYgtvX/C7Rf7R
	 OkhRwNs9XmWcxrKhUINDCtNAm3VmReQ10tlVnXZGZ7Q4noeLNUFyQTI+MEEHRAI30CoQU
	 U2SzSUEqcyEwOkRABWiCPb0LlqOYvklHxbg9TvPMf7vp6k1XPOuIylAki8Zgx4pX7uKXt
	 S7KMgzulNfDzz3OiShnulkm+UFSV3ujxh2jsJPqX3lf9vfdqNnAhSFK5UTBCsxjjMjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022612;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XoTGvquGwkZbFNZ0+jXSNOdntD+raxFNM2QEgkDbE8w=;
	b=OXPQwDm2E1r17vMolshewl9rV+fSJskfc28FpwcQIRyEvK7GNfvJ6ukk9CZ6KMjxDlvs
	 EISBz3gAKRTtdMyfFdGBEGnujnjYlltnT/pYx00pzcFgVtoYQo8YAlaLGdMs1Tj26aNkj
	 X9DQIyTHh7rjjKF7H04QffEZLAKEFI0rWVG3OxmqSRLhXTHNG112OIqZpXMBMseIUOwVB
	 zfoZ8gDrhCMLivjge1SkdNwHrXij5k/4WQZNi+aMBIhSm/V8X78JCME1vLpBLQRMO1aTT
	 yizAY27UmZBl6xtgHsZLF5vY4X2pIupX7P8ZqI2NPNJkSJqw1+XfFD15vskNnLRy+xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4sR10tJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE06606A31A
	for <mptcp@lists.linux.dev>; Fri, 11 Dec 2026 20:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4sR10tJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B8E51F01564;
	Fri, 11 Dec 2026 20:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022612;
	bh=XoTGvquGwkZbFNZ0+jXSNOdntD+raxFNM2QEgkDbE8w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=U4sR10tJeiAtVRrTG4cCzlFGSyDeA0/6XzcLcRTX0yt30PzT4wOx4JR5+HOvYyzD6
	 7gX8hyAS8ObMaa5IbLmvnTV3WDYYyacxbc+wUnsGZCkC5+OVbzd+QwmF1ObjPCdoOP
	 1HqiVHcyNhB9cIel1X8+SPBy1iNf1owa313t7rW+5NmGbPBqEDSkQqqDhkk+hcSugN
	 lyOMlCSWClbFRuwUYIbmWOKV385ta3MlFzcjMaBQUUQteTDHllvv5neag6APOXhicy
	 XG1Yqnz58WqJ3lDUUL/tdPmDRxDOliE5qu091rTEElPIDhWty5xDQHxXjF3i4tk5Dn
	 GFquWWVPh7nmA==
Subject: Re: [PATCH mptcp-next v16 09/12] mptcp: handle RECVERR setsockopt on
 the msk during fallback
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 11 Dec 2026 20:56:52 +0000
Message-ID: <179702261206.3145.4815784880057954082@kernel.org>
In-Reply-To: <82cf7dec6f63376d5bcd9912485ea25dccc26aa6.1796884991.git.tanggeliang@kylinos.cn>
References: <82cf7dec6f63376d5bcd9912485ea25dccc26aa6.1796884991.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The block comment in mptcp_setsockopt() (net/mptcp/sockopt.c,
  lines 1036-1041) still says that once the socket is in TCP fallback,…
- [Low] mptcp: wrong errno for SOL_IPV6 RECVERR on AF_INET fallback when
  IPV6=n

--

mptcp: handle RECVERR setsockopt on the msk during fallback

After an early fallback, mptcp_setsockopt() hands every option to the
single subflow, so turning off IP_RECVERR/IPV6_RECVERR left the msk bit
set and stale errors on the msk error queue. This patch sends the
RECVERR options through the mptcp path even in fallback, so both the
msk and the subflow get updated and both error queues are purged.

> diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
> index 22a00eb003afd..f3fb525158d9a 100644
> --- a/net/mptcp/sockopt.c
> +++ b/net/mptcp/sockopt.c

[ ... ]

> @@ -1032,7 +1042,7 @@ int mptcp_setsockopt(struct sock *sk, int level, int optname,
>  	lock_sock(sk);
>  	ssk = __mptcp_tcp_fallback(msk);
>  	release_sock(sk);
> -	if (ssk)
> +	if (ssk && !mptcp_opt_is_recverr(level, optname))
>  		return tcp_setsockopt(ssk, level, optname, optval, optlen);

[Severity: Low]
This isn't a bug, but should the block comment just above this in
mptcp_setsockopt() be updated too? It still says:

	/* @@ the meaning of setsockopt() when the socket is connected and
	 * there are multiple subflows is not yet defined. It is up to the
	 * MPTCP-level socket to configure the subflows until the subflow
	 * is in TCP fallback, when TCP socket options are passed through
	 * to the one remaining subflow.
	 */

After this change, IP_RECVERR, IP_RECVERR_RFC4884, IPV6_RECVERR and
IPV6_RECVERR_RFC4884 are no longer passed through in fallback. They go
through mptcp_setsockopt_v4()/mptcp_setsockopt_v6() instead.

Would it help to mention this exception in the comment, along with the
reason for it? The reason is that the msk RECVERR bits have to stay
accurate, because sync_socket_options() copies them onto new subflows.

The comment is the same at the end of the series, and no later patch
updates it.

>  
>  	if (level == SOL_IP)

[Severity: Low]
Does this change the errno userspace sees for SOL_IPV6 RECVERR options
on a fallen-back socket when CONFIG_IPV6 is disabled?

mptcp_opt_is_recverr() matches IPV6_RECVERR and IPV6_RECVERR_RFC4884
unconditionally. mptcp_supported_sockopt() also accepts them without
checking CONFIG_IPV6.

Before this patch, an AF_INET msk in fallback passed them to
tcp_setsockopt(ssk, SOL_IPV6, ...). That ends up in ip_setsockopt(),
which returns -ENOPROTOOPT, the same as a plain IPv4 TCP socket.

Now these options skip the fallback path and go to
mptcp_setsockopt_v6() and then mptcp_setsockopt_recverr(). In that
function, the SOL_IPV6 branch is inside #if IS_ENABLED(CONFIG_IPV6).
That branch holds the sk->sk_family != AF_INET6 check that returns
-ENOPROTOOPT. With CONFIG_IPV6=n it is compiled out, so the call falls
through to the final else and returns -EOPNOTSUPP.

Nothing breaks for valid options. However, the errno no longer matches
plain TCP, a CONFIG_IPV6=y build, or mptcp_getsockopt_v6().

Would it be better to move the family check outside the #if block in
mptcp_setsockopt_recverr()? That would also fix the non-fallback
case. Alternatively, mptcp_opt_is_recverr() could match SOL_IPV6 only
when IS_ENABLED(CONFIG_IPV6), so fallback keeps using
tcp_setsockopt().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796884991.git.tanggeliang%40kylinos.cn
