Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343764;
	b=0oCeU/J94tVkfG5xX0eBmtb4vzZXmS+kB5d843sC69TO2tTeKWG/A+WlvAgi/A9sUQlU
	 H5swLi02S9bEY+b1qSxUmRIV/jLPInWJGIL+ngtPlxTaWj4Y+AuBRNElnXbxwIKL/q2c5
	 aQxAqCHKvHtMbb9Ebxz9qxTSByFAxaK2KTs7PByJEjUG/DyV4iqLGFN/8y1TIcvlVhdc6
	 nePAWyoKAcld0MO6MCmNMCUQPTzhlocCm2iaDsOudSw6O8Sk5BrClMyboGUKfmsFHSisp
	 aDAnInhDuWBYvwF0EimyxZ+XLP0e4Rdy37Y3TWuPnwWwRoPCG/lx8lBNI3stUrpjyHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343764;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/dj+NNZ9j+o0iAxBenOPCiSQMGW0sdisMLeTNyQsJpM=;
	b=JgkejIIe1hkgVDB/nNOZRvtuslnzj10o6OQ886ACTClNW84joXF4XbDPQTXr8MasIKNV
	 afHBiaqeJK+hFo1iDZiWc+vcwPfJ9/mcGfNOb4Kw4lhbw+xN/6pQ4LSDc0HdiJm3eJvR/
	 ae+i7uAZSy/GwWeP2Oe7cTmmMJXOK/aO0tSC5/HjyOw+44jWaOTydM9JmPqdNtpOqPtNM
	 hopwXExyPHVsiN3SxzQzaJqaEn3KTWKu6K5Z0fFZ2pyyCsUDEq5lFKrkaMM+IeODPJwkd
	 7ntCNSyQbRXU6io9JIMutjOGX/gDBsc+vEn2vnAv+U+VL4Rhy0N3aldTetCrTrj1HxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDpl7QP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC24606A322
	for <mptcp@lists.linux.dev>; Fri,  4 Dec 2026 00:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDpl7QP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70A061F000CE;
	Fri,  4 Dec 2026 00:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343764;
	bh=/dj+NNZ9j+o0iAxBenOPCiSQMGW0sdisMLeTNyQsJpM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aDpl7QP2rwuLgWQBxNxiJa8+8jUqoXKCUltcs2adNXQN+89JBgwUGuqygl/babgNt
	 3RqqpVewf6z5ppnItwUeoSGErMGsQ73+iQd8BLQ9Ug6i3YAoqyQWpUPLAmYcFrifmV
	 yhCpkleu3sJdHcLkfb7v3EGAvlIkTVrBrcYEgE+JKgTicBI1u5CIys2faxdkZsRXxw
	 63IL2PVFq5fPywuYErP7BX2q5LpL+Xxcl91AUFoh6a5GhEdUvqGGkIqSCVKZU4fV+z
	 afsdT6pEzSZ4LbfBO5wGs5NyZlirat59CGt3ko9JdQakQoIi7RKe3VaCHHYGHrCcYT
	 jfUitu8q2+2vQ==
Subject: Re: [PATCH mptcp-next v30 3/9] mptcp: use SOCK_DONE in mptcp_inq_hint
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 04 Dec 2026 00:22:44 +0000
Message-ID: <179634376400.3143.3053176527978525913@kernel.org>
In-Reply-To: <677cdad7f602be06caad416026c35fc90475684d.1796202728.git.tanggeliang@kylinos.cn>
References: <677cdad7f602be06caad416026c35fc90475684d.1796202728.git.tanggeliang@kylinos.cn>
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

- [Low] The commit message describes only the helper-level change,
  aligning mptcp_inq_hint() with tcp_inq_hint().

--

mptcp: use SOCK_DONE in mptcp_inq_hint

This commit changes mptcp_inq_hint() to check sock_flag(sk, SOCK_DONE)
instead of sk_state == TCP_CLOSE or RCV_SHUTDOWN when the receive queue
is empty, so it matches tcp_inq_hint(). As a result, the hint is now 0
instead of 1 after a local shutdown(SHUT_RD), on closed or unconnected
sockets, and after an abortive close without a prior DATA_FIN.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index a6780579fda17..c7c65ba86b3fb 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -2499,7 +2499,7 @@ static unsigned int mptcp_inq_hint(const struct sock *sk)
>  		return (unsigned int)hint_val;
>  	}
>  
> -	if (sk->sk_state == TCP_CLOSE || (sk->sk_shutdown & RCV_SHUTDOWN))
> +	if (sock_flag(sk, SOCK_DONE))
>  		return 1;

[Severity: Low]
The commit message only covers the helper and the TCP_CM_INQ cmsg. Should
it also say that the SIOCINQ/FIONREAD ioctl result changes for userspace?

mptcp_ioctl() returns the helper's value directly:

net/mptcp/protocol.c:mptcp_ioctl() {
    ...
		*karg = mptcp_inq_hint(sk);
		release_sock(sk);
    ...
}

So with this patch, ioctl(fd, FIONREAD) on an MPTCP socket with an empty
queue now returns 0 instead of 1 in the four cases listed above.
mptcp_rcv_space_adjust() also calls the helper:

	copied -= mptcp_inq_hint(sk);

The "align with tcp_inq_hint()" reasoning covers only the cmsg path. TCP
handles SIOCINQ with tcp_inq(), not tcp_inq_hint(), and tcp_inq()
subtracts the FIN:

include/net/tcp.h:tcp_inq() {
    ...
		/* Subtract 1, if FIN was received */
		if (answ && sock_flag(sk, SOCK_DONE))
			answ--;
    ...
}

As a result, TCP FIONREAD reports 0 at EOF. After a peer DATA_FIN, MPTCP
FIONREAD still reports 1, or N+1 when N bytes are queued.

That EOF difference is not new. The old code also returned 1 once
RCV_SHUTDOWN was set, and mptcp_check_data_fin() sets RCV_SHUTDOWN
together with SOCK_DONE.

The mptcp_inq selftest does not cover this either. process_one_client()
in tools/testing/selftests/net/mptcp/mptcp_inq.c checks FIONREAD only
while data is queued. At EOF it checks only the cmsg value.

Could the commit message describe the user-visible FIONREAD change? Also,
since this alters behaviour seen by userspace, is a Fixes: tag intended?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796202728.git.tanggeliang%40kylinos.cn
