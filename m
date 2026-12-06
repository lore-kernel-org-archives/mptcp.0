Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591326;
	b=NHADCSimfR6gAcFu/jbSatg7s0YqTC1QvRj+UEsYw3rGjTO6KXzNFSx8sVExZJzdq8Wh
	 DSyFSNQ9kTqLaPn+FMGzUa5gV9MtezyxlakSBcJgxAiZZk8xu4p/HpgRQaE/dbHCbx8D6
	 mGMZnINSVqxr0RHX9YZODToIINDFv71BoYBseIkaO5iUn0cy2ay3UrzJwZhurykCBVzPy
	 rbV+HJBoId/IkSdKXW/7jT9XRJ2+Tlfp/cX3oL3tBxsT2+eXEEnGR/jEqoU+EVOlzaOkH
	 vRNNlqL2tA7gzFSJajPOfKjiV9Q/F0YtZaZ6P1ZwMRjZ15xt9CAjwOzMFvqRmG3sI2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591326;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gb9xkqIG+W9zKW1CbDz7oofGRGNR4pZZ0fGURxts9HQ=;
	b=27P1V7n57udxfwC2Tb/y4oYQBI5YI/P5gnQ8fHHPg8Ohaoi5M2fjQFlO9C/2znZEzAsu
	 eH3R70f15tiJ8IDhv4Z44o2uw3rfymhN7TJyXNAYK9GXFTYyfBOC1LAE9/1bOCRNvEEHr
	 tSNT70pW9GcY6wS/qaDDnXEeJJ9Ix7GUapgoOYyY4Sch2ev2NLTCFjmzSRR5WKEUJRNN/
	 3SatRrORHK4CbZR6Te4ZVRKcr31hF+99cd/gQxTdRGfvpuF6p6m9JSQl2KIYNlVR2gLpx
	 e9Qz0p2JShz7A6qn2vzREijjaBNDT++ERwlt7kRsjm7jYe3FQfgxP4Y6xVf7nfOwoIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVvn0H7N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2230A606A31F
	for <mptcp@lists.linux.dev>; Sun,  6 Dec 2026 21:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVvn0H7N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB9031F00A07;
	Sun,  6 Dec 2026 21:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591326;
	bh=gb9xkqIG+W9zKW1CbDz7oofGRGNR4pZZ0fGURxts9HQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NVvn0H7NXDpPhOvxbhNCShPuDlogl4GJeDWh1qAor5+JHPT1qCfLRNCP7tAx8yEn3
	 lUDWK2b7LKUuuejrADY4UUlmoNtpw0+RUXLxUi6WFw58slInde+WBcGynQ0sU0CSj0
	 eB2Pzu8Puyhu+L7gXf92zV5g1BvtejKIORXUSogf7DX49ieo4I9B6H3+w+fvngmehO
	 givmvEvL2xr+lB+56vBWU4RpRc/nGeoNw3TnKcDq9Ct1ZBcpFDwlxwgf2hgCqQ+aPU
	 DRAUskGMh8bUzLntQhmOTCVnqg7q/3J8a2LbqUVQejfRx+Qp2Ku5HxWYYtlUCiHgE9
	 Zijs/Saw8yWCg==
Subject: Re: [PATCH mptcp-next v12 3/4] mptcp: add sendmsg_locked to proto_ops
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Sun, 06 Dec 2026 21:08:45 +0000
Message-ID: <179659132538.3145.12702720556273385175@kernel.org>
In-Reply-To: <3c4ef2cd49279325087b1dd4716e3ff7b10860fd.1796455402.git.tanggeliang@kylinos.cn>
References: <3c4ef2cd49279325087b1dd4716e3ff7b10860fd.1796455402.git.tanggeliang@kylinos.cn>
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

- [Low] The patch adds `.sendmsg_locked = mptcp_sendmsg_locked` to both
  `mptcp_stream_ops` and `mptcp_v6_stream_ops`, but no in-tree code can…
- [Low] The commit author is `Geliang Tang <geliang@kernel.org>`, but the
  only Signed-off-by trailer is `Signed-off-by: Geliang Tang…

--

mptcp: add sendmsg_locked to proto_ops

This splits mptcp_sendmsg() into mptcp_sendmsg_locked(), which expects
the caller to hold the msk socket lock, and a small wrapper that takes
and releases the lock around it. It also adds .sendmsg_locked to
mptcp_stream_ops and mptcp_v6_stream_ops.

> mptcp: add sendmsg_locked to proto_ops
>
> MPTCP currently provides a standard sendmsg() implementation which
> acquires and releases the socket lock internally. However, certain
> upper layers need to call the sendmsg method while the socket lock
> is already held.

[ ... ]

> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the Author address is geliang@kernel.org and the only
Signed-off-by uses tanggeliang@kylinos.cn. There is no in-body From: line
to match them up, so checkpatch will report FROM_SIGN_OFF_MISMATCH.

Another patch in the same series, "mptcp: update mptcp_check_readable",
signs off as geliang@kernel.org. Could the trailers be made consistent?

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index e4cd089ffc3b2..46666dc1a2f58 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -5133,6 +5143,7 @@ static const struct proto_ops mptcp_stream_ops = {
>  	.set_rcvlowat	   = mptcp_set_rcvlowat,
>  	.read_sock	   = mptcp_read_sock,
>  	.splice_read	   = mptcp_splice_read,
> +	.sendmsg_locked	   = mptcp_sendmsg_locked,
>  };

[Severity: Low]
Can any in-tree caller reach this op on an MPTCP socket? The same question
applies to the matching entry in mptcp_v6_stream_ops.

The only code that dispatches through sock->ops->sendmsg_locked is
sendmsg_locked() in net/core/skbuff.c:

net/core/skbuff.c:sendmsg_locked() {
    ...
	if (!sock->ops->sendmsg_locked)
		return sock_no_sendmsg_locked(sk, msg, size);

	return sock->ops->sendmsg_locked(sk, msg, size);
}

It is used by skb_send_sock_locked(), which is only called from
net/xfrm/espintcp.c. It is also used by
skb_send_sock_locked_with_flags(), which is only called from
drivers/net/ovpn/tcp.c.

espintcp is a TCP ULP, and an msk rejects TCP_ULP:

net/mptcp/sockopt.c:mptcp_setsockopt_sol_tcp() {
    ...
	case TCP_ULP:
		return -EOPNOTSUPP;
    ...
}

ovpn_socket_attach() only handles IPPROTO_UDP and IPPROTO_TCP sockets, and
an msk is IPPROTO_MPTCP.

The commit message names kTLS and sockmap as the intended users. Both still
call tcp_sendmsg_locked() directly, for example:

net/tls/tls_main.c:tls_push_sg() {
    ...
		ret = tcp_sendmsg_locked(sk, &msg, size);
    ...
}

net/ipv4/tcp_bpf.c does the same. Nothing later in the series seems to add
a caller.

If so, mptcp_sendmsg_locked() is only reached through the new
mptcp_sendmsg() wrapper, and both .sendmsg_locked entries are unused for
now.

Would it be better to add this hook together with its first user? That way
the op's contract, such as which flags are honoured and how
MSG_SENDPAGE_DECRYPTED is handled, can be reviewed against a real caller.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796455402.git.tanggeliang%40kylinos.cn
