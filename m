Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943382;
	b=Z3Il3Vqh5OxN+6OYSl/DzVXfYxKxlmGAULkI8c5v30dFjI0XoravZheJGVNkALIMa+PM
	 VwwXVsMzw6MrU3wTI8WtUImHApbd3F8tvINJ893Y13cS79vxhnXwtgPY0A26E6S3rREHn
	 A7E9/myCZqDhQhPEYikgyI2TVmGGxmz77fx+M5iCyTLEnR/t/RPv62glw1bG0XT2zWYAL
	 eAjvxx1U9d2HoYQSFG1wlZJ6hY5mo1SEIR7OhWEGZuus+4v2I6vvVqJ9dV5iECOEHnYCu
	 iyueIi0wkq+Ps9oWZEQxkAJ9nRgKZQkkIwlxdKfvA5CHP/psYYeZB6F13ZyH36vTrSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943382;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RfMNbutIZV+NXux720elWC6zb3SPhAoqYp1bpwopfCc=;
	b=HdSGt8b/xfMvTA84ilEjgYlKhlMW40fPEIiL3KF07LH54eaPGrgj59lFrO7E+DdeDzTz
	 aRap+hwQ9BMuWtz5HGFkZf8snZA+kxxhr74KhFg/XjJTh5GD7tl5KtEdW0aAcwPBVsXri
	 hSI9xz5WQjjX0djLZL5hPVuM7GscYE8g0nMV2QePxIMabkEMbDLo0KKiiDJt3nX3w0jcZ
	 y8pl/7MM8H9i5L9PZz9s94ALIBY9s94SmYfj0Z1p1zvj8TOONHCVmhxdkbxN5N1jHFtBN
	 j8GkgoRSVAdbETDJwR/rn0EWIJn+ZQnvtKXJ4elL0Gf/eDGGRW4lcq4KHtS/DRgq12w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbQGlZJU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07187606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 22:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbQGlZJU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CC521F00A18;
	Thu, 10 Dec 2026 22:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943381;
	bh=RfMNbutIZV+NXux720elWC6zb3SPhAoqYp1bpwopfCc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NbQGlZJUoQ4mHChVlxxBz5QcJh9iSeo2gmB4Um5OWIdUOjajOzAcluBWVfEBZwrjR
	 UnPz/Etb36Njt6Qa3R6j1+FMXFmgbhr+Xkt9qa1n9eroEeFqWuJ3o+U3nvmF+ioXwv
	 A3XUWoW05ijQxMzlVZX7tvA6hTp7ABJ2EAnpjI5jvWEW1gpTmlHw0/BJELQH7bArqv
	 Y4sBeGeZWlPmohwMa7NzSGeLK0NhCQTRojy62+QRRzCzvU2UWYnF2ob4Az9s8/tDEB
	 ySh2tSi4/jPrJac7+BpGrqLS+4iGnARzYCe1+pGrdzMddeTMZGybSt3WUwMRr7eO9A
	 sgy70rCWqfAWg==
Subject: Re: [PATCH mptcp-next v14 11/11] mptcp: forward ICMP errors to the
 msk error queue
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Thu, 10 Dec 2026 22:56:20 +0000
Message-ID: <179694338096.3145.10731437867367706558@kernel.org>
In-Reply-To: <4dba76b39aec67849747f852c0c6cb708597a12a.1796808587.git.tanggeliang@kylinos.cn>
References: <4dba76b39aec67849747f852c0c6cb708597a12a.1796808587.git.tanggeliang@kylinos.cn>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] mptcp_errqueue_skb_forwardable() (net/mptcp/protocol.c) drops
  handshake ICMP errors for AF_INET6 MPTCP sockets that connect to an…
- [Medium] After an MPTCP socket has fallen back to TCP, disabling
  IP_RECVERR or IPV6_RECVERR no longer purges ICMP errors that this…

--

mptcp: forward ICMP errors to the msk error queue

This patch forwards SO_EE_ORIGIN_ICMP/ICMP6 records from the initial
subflow's error queue to the msk error queue, when RECVERR is set on the
subflow. Applications then get POLLERR and MSG_ERRQUEUE notifications when
the initial handshake fails. MP_JOIN handshake errors are still dropped,
and mptcp.rst documents the new behavior.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 5bb876bc93be9..2d6bc5e7944c6 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -920,12 +920,29 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
>  	return moved;
>  }
>  
> -static bool mptcp_errqueue_skb_forwardable(const struct sk_buff *skb)
> +static bool mptcp_errqueue_skb_forwardable(const struct sock *sk,
> +					   const struct sock *ssk,
> +					   const struct sk_buff *skb)
>  {
> -	/* Subflow-level ICMP errors are dropped: the legacy RECVERR ABI
> -	 * cannot convey their per-subflow peer identity.
> +	u8 origin = SKB_EXT_ERR(skb)->ee.ee_origin;
> +
> +	if (origin == SO_EE_ORIGIN_TIMESTAMPING)
> +		return true;
> +
> +	/* TCP queues ICMP errors for failed handshakes. Only the initial
> +	 * subflow's SYN was sent to the peer specified by connect().
>  	 */
> -	return SKB_EXT_ERR(skb)->ee.ee_origin == SO_EE_ORIGIN_TIMESTAMPING;
> +	if (ssk != mptcp_sk(sk)->first)
> +		return false;
> +
> +	switch (origin) {
> +	case SO_EE_ORIGIN_ICMP:
> +		return inet_test_bit(RECVERR, ssk);

[Severity: High]
What happens here when an AF_INET6 MPTCP socket sets IPV6_RECVERR and then
connects to a v4-mapped address such as ::ffff:a.b.c.d?

In that case tcp_v6_connect() switches the initial subflow to the mapped
ops:

net/ipv6/tcp_ipv6.c:tcp_v6_connect() {
    ...
		WRITE_ONCE(icsk->icsk_af_ops, &ipv6_mapped);
		if (sk_is_mptcp(sk))
			mptcpv6_handle_mapped(sk, true);
    ...
}

ICMPv4 errors for the SYN then go through tcp_v4_err()->ip_icmp_error().
That queues a record with ee_origin = SO_EE_ORIGIN_ICMP on the subflow.

IPV6_RECVERR only sets INET_FLAGS_RECVERR6 on the subflows, through
mptcp_setsockopt_recverr()->mptcp_setsockopt_all_sf(). So
inet_test_bit(RECVERR, ssk) is false here, and
__mptcp_subflow_splice_errqueue() frees the record with kfree_skb().

Plain TCP on the same AF_INET6 socket keeps the record, because
ipv6_recv_error() accepts SO_EE_ORIGIN_ICMP:

net/ipv6/datagram.c:ipv6_datagram_support_cmsg() {
    ...
	if (serr->ee.ee_origin == SO_EE_ORIGIN_ICMP ||
	    serr->ee.ee_origin == SO_EE_ORIGIN_ICMP6)
		return true;
    ...
}

The commit message says "If the application enables IP_RECVERR or
IPV6_RECVERR before connect(), it can not get any error notification when
the initial subflow handshake fails". Can dual-stack applications using
AI_V4MAPPED still hit that case?

The new mptcp.rst text also says that enabling either IP_RECVERR or
IPV6_RECVERR before connect() is enough. For v4-mapped destinations, the
application would also need IP_RECVERR, which TCP does not require.

The RECVERR check also differs from TCP depending on the family.
tcp_v4_err() queues SYN-time ICMP errors without checking RECVERR at all,
while ipv6_icmp_error() already checks RECVERR6. So the comment "TCP queues
ICMP errors for failed handshakes" does not quite describe this check.

Would it work to accept SO_EE_ORIGIN_ICMP when ssk->sk_family == AF_INET6
and RECVERR6 is set? Another option is to rely on what TCP already queued
on the subflow, rather than testing RECVERR again here.

> +	case SO_EE_ORIGIN_ICMP6:
> +		return inet6_test_bit(RECVERR6, ssk);
> +	default:
> +		return false;
> +	}
>  }

[Severity: Medium]
ICMP/ICMP6 records can now end up on msk->sk_error_queue. After early
fallback, can they survive a later setsockopt(IP_RECVERR, 0)?

The commit message says "Reading the option from the subflow also keeps
this correct after early fallback, when setsockopt() is delegated to it."
In fallback mode, mptcp_setsockopt() passes the option straight to the
subflow:

net/mptcp/sockopt.c:mptcp_setsockopt() {
    ...
	lock_sock(sk);
	ssk = __mptcp_tcp_fallback(msk);
	release_sock(sk);
	if (ssk)
		return tcp_setsockopt(ssk, level, optname, optval, optlen);
    ...
}

So do_ip_setsockopt(IP_RECVERR, 0), or the IPV6_RECVERR equivalent, only
calls skb_errqueue_purge() on ssk->sk_error_queue.

A possible sequence:

setsockopt(IP_RECVERR, 1)
connect()
  mptcp_connect() falls back early (MD5SIG, mptcp_active_should_disable(),
  or mptcp_token_new_connect() failure)
ICMP error for the SYN
  tcp_v4_err()->ip_icmp_error()
  __mptcp_subflow_error_report()->__mptcp_subflow_splice_errqueue()
    ssk == msk->first and RECVERR is set on ssk, so the record is moved
    to msk->sk_error_queue
setsockopt(IP_RECVERR, 0)
  tcp_setsockopt(ssk) purges only the subflow queue

The stale ICMP record keeps EPOLLERR set in mptcp_poll(), and
recvmsg(MSG_ERRQUEUE) still returns it. Plain TCP would have dropped it.

Before this patch only TIMESTAMPING records were forwarded.
skb_errqueue_purge() keeps those anyway, so this could not happen before.

There also seems to be a smaller window without fallback.
mptcp_setsockopt_recverr() first calls ip_setsockopt() on the msk, which
clears the msk bit and purges the msk queue. Only after that does it clear
the subflow bits through mptcp_setsockopt_all_sf() under lock_sock().

This function reads the subflow bit. Could an ICMP error spliced during
that window end up on the already purged msk queue while RECVERR is 0 on
the msk?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796808587.git.tanggeliang%40kylinos.cn
