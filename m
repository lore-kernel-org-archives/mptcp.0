Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022614;
	b=E/NpGn6cDSBaT16uzlsKNUlGPpEsPxYSo25OC5BCWi+yrOOZdr/qFw+KnJGCCFCMIIeR
	 xdTyj3sl5gcjQ1cVTsDt4TMS3woy7Zqx9Xe5wDchyYRrH4k7ql9xmrKXMicpxWOXyMDxT
	 MUufV0v+17ngMCEMjnCXa8/rhXysuL1vqO5mXFaDn3ghzMb0wEJfm+j9vCGNasaU0rWL5
	 VczaAuJ5VNn52CakLv9E4t4TgzPd5f+62W0VKYNcV6TZpV1X7Pz230xj3uF4DDFWQkRhM
	 bZK/7aO8ue0kFSfwZeRyAj9iQHwYNctLmWePCPSO/naIq8aIPygs8HwbX8InnXpP7Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022614;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZRBe8F1mwVWP2Ag1lPrXtclP9jEsWfE55HfzUdY4bP4=;
	b=2urO2o533n5laKhSdXp4FRS+Y9mw8XnBICY82s2iNbMJbQw5TIBsEAizxgCsa+0PnLKj
	 sIxSdVPrz8MPtvhqu7yE3Z8M15BH+Yf/0U14gzt5kcA9gXhrvw1OPVk1ufHLtt04V8h1n
	 xlscCxR4eKvCRaShY3AYfgbYZMNa6NRUSOTI1bT308X9GYqequbDcBYj83cX/ghDbrrJ1
	 /8Gc0m0X7RgXIjIfV7aRyrVKmzzdLif7Z9JbK0xNrZqkrfRlScTRVr23w9kTBSbXSAO68
	 vyUSTlw1bGEOQRVqIDKnI4bjUMaJ7Jd4VkjBrzcgTfa+sN9JLNULZd4NwsUgoj1v3ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWpV6pYa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE30606A31A
	for <mptcp@lists.linux.dev>; Fri, 11 Dec 2026 20:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWpV6pYa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AB851F01563;
	Fri, 11 Dec 2026 20:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022613;
	bh=ZRBe8F1mwVWP2Ag1lPrXtclP9jEsWfE55HfzUdY4bP4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TWpV6pYai8ayK4m5PynDoWeUTrVWmee7EzK7TkMEWiZRfI/Mjh17rx1ZDXPB8JUhk
	 XFoWdD8wdgiuVJrgdi8I25UY50Ozjus3bSOvwWWczgPupLrHbre/hOS7GPEICVbWK/
	 EHtdRrglltvg8okouO2kO5OVPNgJPyHTx93r43v28Gl+lUwWO87983LOrS2Etp7Nzz
	 PWXC9IwG11nOvlW3n9RL97v4LLRDCVzOeaouw90dd4VzXzLW6QisY6i/WMDe+X7qp8
	 SQCK9rFB7O9OyJahF3D3QEeWWQYU6pUDY7htuv6IHdGiCIKKFe1MBUcmjipFIEwP5f
	 yf7FcOw7IDbMA==
Subject: Re: [PATCH mptcp-next v16 11/12] mptcp: forward ICMP errors to the
 msk error queue
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 11 Dec 2026 20:56:52 +0000
Message-ID: <179702261294.3145.11180513971616385639@kernel.org>
In-Reply-To: <e9553f6a9d7e320018aaf358977b49772a37e168.1796884991.git.tanggeliang@kylinos.cn>
References: <e9553f6a9d7e320018aaf358977b49772a37e168.1796884991.git.tanggeliang@kylinos.cn>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In net/mptcp/protocol.c, mptcp_errqueue_skb_forwardable() picks
  the RECVERR bit to test from the error's origin, not from the…
- [Low] The commit message overstates how bad things were before the
  patch.

--

mptcp: forward ICMP errors to the msk error queue

Before this patch, mptcp_errqueue_skb_forwardable() forwarded only TX
timestamps. Now it also forwards SO_EE_ORIGIN_ICMP/ICMP6 records from the
initial subflow to the msk error queue when the matching RECVERR bit is
set on the subflow. Errors from MP_JOIN subflows are still dropped, and
mptcp.rst documents the new behavior.

> Now only TX timestamps are forwarded from the subflow error queues to
> the msk, ICMP errors are dropped. If the application enables IP_RECVERR
> or IPV6_RECVERR before connect(), it can not get any error notification
> when the initial subflow handshake fails. This is different from TCP:
> poll() does not report POLLERR, and recvmsg(MSG_ERRQUEUE) returns EAGAIN.

[Severity: Low]
Is "can not get any error notification" accurate for the code before this
patch?

A hard ICMP error during the handshake already reaches the msk:

tcp_v4_err() / tcp_v6_err()
  tcp_done_with_error()        /* sets ssk->sk_err */
    sk_error_report(ssk)
      subflow_error_report()
        __mptcp_subflow_error_report()

While the msk is in TCP_SYN_SENT, __mptcp_subflow_error_report() does:

	WRITE_ONCE(sk->sk_err, -err);
	...
	sk_error_report(sk);

mptcp_poll() then reports EPOLLERR based on sk_err:

	if (READ_ONCE(sk->sk_err) ||
	    !skb_queue_empty_lockless(&sk->sk_error_queue))
		mask |= EPOLLERR;

So connect() and SO_ERROR already return the error, and a non-blocking
connect already sees POLLERR.

Two things seem to be missing. One is the extended record from
recvmsg(MSG_ERRQUEUE) with the ICMP type, code and offender. The other is
a POLLERR that stays set after sock_error() has consumed sk_err.

Could the commit message say that more precisely?

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 214c96122952a..7d2bafd17beae 100644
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
Does this drop ICMPv4 handshake errors for a v4-mapped connection on an
AF_INET6 MPTCP socket that has only IPV6_RECVERR enabled?

The bit tested here depends on the error's origin, not on the subflow's
family. Take an AF_INET6 MPTCP socket that sets only IPV6_RECVERR, which
the new mptcp.rst text says is enough, and connects to ::ffff:a.b.c.d.
The initial subflow uses the v4-mapped ops, and an ICMPv4 error takes this
path:

tcp_v4_err()
  ip_icmp_error()              /* SO_EE_ORIGIN_ICMP on ssk */
    sock_queue_err_skb(ssk)
      sk_error_report(ssk)
        subflow_error_report()
          __mptcp_error_report()
            __mptcp_subflow_splice_errqueue()
              mptcp_errqueue_skb_forwardable()

IPV6_RECVERR sets only INET_FLAGS_RECVERR6 on the msk. Through
mptcp_setsockopt_recverr() it sets the same bit on the subflows:

	case IPV6_RECVERR:
		val = inet6_test_bit(RECVERR6, sk);

The IPv4 RECVERR bit stays clear, so inet_test_bit(RECVERR, ssk) returns
false. __mptcp_subflow_splice_errqueue() then frees the record with
kfree_skb().

The application gets EAGAIN from recvmsg(MSG_ERRQUEUE), and no POLLERR
once connect() has consumed sk_err. Plain TCP returns this record in the
same setup: ip_icmp_error() has no RECVERR check, and ipv6_recv_error()
handles the v4-mapped record.

Could the check use ssk->sk_family, or accept either bit on AF_INET6
subflows, or drop the gate as TCP does?

The same case also contradicts the new mptcp.rst text, which says
enabling IP_RECVERR or IPV6_RECVERR before connect() is enough to receive
ICMP errors for the initial subflow's handshake.

The code comment above, "TCP queues ICMP errors for failed handshakes",
suggests TCP behaves the same way. However, TCP queues ICMPv4 handshake
errors whether or not IP_RECVERR is set, while MPTCP now needs the
opt-in. The selftest later in the series expects an empty errqueue with
RECVERR off, so the stricter behavior looks intended. Should it be
documented as a difference from TCP?

> +	case SO_EE_ORIGIN_ICMP6:
> +		return inet6_test_bit(RECVERR6, ssk);

The RECVERR6 test for SO_EE_ORIGIN_ICMP6 adds little at queue time,
because ipv6_icmp_error() already returns early when the bit is clear:

	if (!inet6_test_bit(RECVERR6, sk))
		return;

It only matters if the option is cleared after the record was queued.

The last patch in the series, "selftests: mptcp: sockopt: check RECVERR
errqueue", doesn't cover this case. For ::ffff:127.0.0.1 it sets
IP_RECVERR (SOL_IP) on the AF_INET6 socket, so the IPV6_RECVERR-only path
is never tested.

> +	default:
> +		return false;
> +	}
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796884991.git.tanggeliang%40kylinos.cn
