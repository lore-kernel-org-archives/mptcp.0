Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953630;
	b=DD2T3Yf6EJEPG7jPTxFYQQJgEqWoRM39aO7o9etSEjhWLg53oZPglApP4CzDTs7fIpbf
	 D+3BsNvEdz28RrpW6rBKy4ntLROLO6EMDIbVQRchC2FtTH0jEFnG93ZwB6Fqob4ge4DgQ
	 ILIgjOswwZYjr1BPBdJque8xniZowi/O4WzoaSDfoC7RTxyUTw3O/VyEIlHls/Jxkfum1
	 sl3LWIZrCJ8B7rwUBmstNanvzY1kJbmrjSulp3D721xCTpCd3HMoMU/kY8Tx3ao8RzIGo
	 MiLwbaI0n4a1+w8uBbt1jms2O8z0VDPXJp2nWAI+mrsKCqMEskOT4te/m8C74mr4fuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953630;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G/SdYoJWI4hAclx8vylPoau0CzJAefcQlTOJ2RpvKUE=;
	b=vB6pJ+vbaWDO/qFTQ7edGbAJS0Vin1uB/Tdl/Bz9Cji1L/vSYilyQM+aY767EoeHk5AI
	 U8MzOn9/xzIQxi2uJKqbvHSKjVZvS6Ory8aZuhOUgOEbX5StPYFdCzSqgNRX2UYRu+oJG
	 QhSLwROqAHPexETvR1C4hGtfpDWJqRLzZ895rz63c87+J6ZJeOArYTZdzTLc/dqSIKtRA
	 SFjr9JU3Yxe/oDX651PciSIJ3XG5rrO7L2Up7qtvevpbT7fzErTzDYP2zolUXrtegj7Yd
	 l0Xp+SjfqUp/l5cRkln0qjoVL1bOZdDnvFZyulNJNjTiPBfnsa4cL7goq7S9cHYPYkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCe2LmJi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E430606A334
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCe2LmJi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C31581F000DB;
	Tue, 22 Dec 2026 15:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953630;
	bh=G/SdYoJWI4hAclx8vylPoau0CzJAefcQlTOJ2RpvKUE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TCe2LmJiAN41vYDR9deu3qyCQeYz6d/b3YY+hSope0uDEbu0LR8nEG9pKu4pLk8QM
	 A24QN/IrHt5E9iHdh/REj1aB3jJxMGRMNykVwBgH5GOJdpap/EiWro6kuOYoOrHJpY
	 W130MTQKZ4HqOeA+YFaPBGDpMGEmMENPQ3IczqdZNF551I+DeD6Ed4EtnXpF+JXOzL
	 R8ohwaWYm2Szm6FrpTudb45Qa7W1YPr6PNjXOF/zgXE4/q1vqpi7AQEsuiMUJtBd3W
	 L+SlfYM7JJMZjmOGdebxT56+EZMer6EmpDajeCPmWOvk1p8hhWm1oaJZYGDtoER0oS
	 0oogk7J5405Qg==
Subject:
 Re: [PATCH mptcp-next v18 5/7] mptcp: handle so_zerocopy in setsockopt
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Tue, 22 Dec 2026 15:33:49 +0000
Message-ID: <179795362931.3131.11595231220828726844@kernel.org>
In-Reply-To: <464998ff26e6f6425a3cc71209ecad0f2ce8ef35.1797818330.git.tanggeliang@kylinos.cn>
References: <464998ff26e6f6425a3cc71209ecad0f2ce8ef35.1797818330.git.tanggeliang@kylinos.cn>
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

- [Low] mptcp_setsockopt_sol_socket_zerocopy() (net/mptcp/sockopt.c) and
  sync_socket_options() set SOCK_ZEROCOPY on every subflow, and…
- [Low] The commit's author address and its Signed-off-by address differ.

--

mptcp: handle so_zerocopy in setsockopt

This patch adds SO_ZEROCOPY handling to MPTCP setsockopt. The new handler
sets SOCK_ZEROCOPY on the msk, bumps setsockopt_seq and propagates the
flag to all subflows. sync_socket_options() is also extended to copy the
flag to new subflows.

> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the Signed-off-by address doesn't match the author
address (Geliang Tang <geliang@kernel.org>). checkpatch.pl reports this as
"From:/Signed-off-by: email address mismatch".

Could the Signed-off-by be changed to match the author, or could an
in-body From: be added? The same mismatch shows up on the other commits
in this series, such as "mptcp: add msg_zerocopy support" and "selftests:
mptcp: cover msg_zerocopy test".

> diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
> index 76d87e5444a9a..cb9cc54f6a523 100644
> --- a/net/mptcp/sockopt.c
> +++ b/net/mptcp/sockopt.c
> @@ -185,6 +185,31 @@ static int mptcp_setsockopt_sol_socket_tstamp(struct mptcp_sock *msk, int optnam
>  	return 0;
>  }
>  
> +static int mptcp_setsockopt_sol_socket_zerocopy(struct mptcp_sock *msk, int val)
> +{
> +	struct mptcp_subflow_context *subflow;
> +	struct sock *sk = (struct sock *)msk;
> +
> +	if (val != 0 && val != 1)
> +		return -EINVAL;
> +
> +	lock_sock(sk);
> +	sock_valbool_flag(sk, SOCK_ZEROCOPY, val);
> +	sockopt_seq_inc(msk);
> +
> +	mptcp_for_each_subflow(msk, subflow) {
> +		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
> +		bool slow = lock_sock_fast(ssk);
> +
> +		sock_valbool_flag(ssk, SOCK_ZEROCOPY, val);
> +		WRITE_ONCE(subflow->setsockopt_seq, msk->setsockopt_seq);
> +		unlock_sock_fast(ssk, slow);
> +	}

[Severity: Low]
Does anything read SOCK_ZEROCOPY on a subflow?

As far as I can tell, only the flag on the msk decides whether
MSG_ZEROCOPY is honored:

net/mptcp/protocol.c:mptcp_sendmsg() {
    ...
	if (!sock_flag(sk, SOCK_ZEROCOPY))
		msg->msg_flags &= ~MSG_ZEROCOPY;
    ...
}

The ubuf is allocated and completed against the msk. Subflow skbs are
built by mptcp_sendmsg_frag(), which attaches the ubuf with
skb_zcopy_set(). That means tcp_sendmsg_locked() never runs on a subflow,
and it is the only TCP code that reads SOCK_ZEROCOPY.

getsockopt(SO_ZEROCOPY) also reads the msk. SO_ZEROCOPY is not in the BPF
sockopt allow-list in net/core/filter.c either.

If that's right, can the subflow loop and the sockopt_seq_inc() call be
removed here, so that only the msk flag is set? The same question applies
to the line added to sync_socket_options():

	sock_valbool_flag(ssk, SOCK_ZEROCOPY, sock_flag(sk, SOCK_ZEROCOPY));

The other options that sync_socket_options() copies (SOCK_DBG,
SOCK_KEEPOPEN, sk_mark) are all read by the TCP subflow. The function also
skips the RECVERR6 bits on v4 subflows on purpose, so that it doesn't
leave unused state on them.

The commit message says the patch "propagates the flag and the new seq to
all subflows" and that "sync_socket_options() also copies SOCK_ZEROCOPY to
new subflows". It doesn't say why the subflows need the flag. If there is
a reason to keep it, could the commit message explain it?

> +
> +	release_sock(sk);
> +	return 0;
> +}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797818330.git.tanggeliang%40kylinos.cn
