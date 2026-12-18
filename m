Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572252;
	b=CrY/4Z6kzUhdqaBxeTI15WS5h/bQ39o7im50+99Y1ChfLN+NKotfe5dGsEv1CmD3mUq7
	 Mx9zw1RTx3KmNVSYRWI5H0MeuztEaQtRTncocAFjoM9/v9wE/QP+/9T3X6r9C6dezgGwk
	 H744zOhZ1j8Tyy+aRb57w3TG4mUrWvb72v3hOff6f+98XOsfWmVUN7PWANtMm1rdTZKUc
	 FTfGq6o7PfTSdWujntAjelcHY6xHWOPQnanEz/o53nQSWmpxWqNoyRk2ih3KeMLxapJJS
	 Jw7cYJztLgd0Ad1HzazR1YGoRydITrxaF7IMea8xcvqj3v3v/ZEEMuJea1QbbsnooxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572252;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=l+a8CI8oDkKgavymoFpyYePblevfpeUN9mUYsKPlPV8=;
	b=q2JsQjMFW3whU5O2GW/LfivTO8e9AE/cv8YurRQQj/LnzqVMFy3yrigmhM7z6RdISR3S
	 f9MfnARJsn04QqCPnQTdFzTK/KgiOqdfZYdtefJAc2CtRjLPlvgifxxTrR9ccj0NtZYTK
	 RtFQ9PvX0qIWYD+jURr1BuJv7BKLsCAZc+zw6JUXiqz2j1TTX8ViaezqFX9HUIY+COwK+
	 eZgYnZcZXPJWh2TpF9qMIGDgJILX53WlxtoiIAcvswnU4v7bDQDpLDh7QY2LOPvFeXikH
	 9bRjuwe8ZUKW3HvsjSRo+jTDTU+e7fLpTK0nCO3oSE6PjDlvsy9F7vpLZEzo02cgASg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMMAticF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B41606A31D;
	Fri, 18 Dec 2026 05:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMMAticF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76C0A1F000D9;
	Fri, 18 Dec 2026 05:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572252;
	bh=l+a8CI8oDkKgavymoFpyYePblevfpeUN9mUYsKPlPV8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZMMAticFa0A04XkBcD7++UXzRJgmVOA9XPX1rRb2rb5ic1gxz176NtLjaf0cWlgWn
	 tVYjPnZKEYHEz3Hxmxcg75LaHkA6JyKf0AaXwrQsUi2xMjIqadXGe/USmMM+Kz8JGF
	 uBAx6RthvhEM5XiR1tyE/Q5R5nj8pZWwZdEMt+9rmnKsM4MCfsh7tFZOdhX9Mj5y71
	 2lVz6WPreTyJXuVgfiyC1SAnWqm5JpvkDM/x8w5T7LiG8JPUHMpsNH9jkoIRZyBJVH
	 Sw/hpX6vymCVxVtUdpo6SV765wfC83GiOawPRcwH747CJm9ldCMR7huOWuSwuVTGd1
	 LguNM2cH1EI2A==
Subject: Re: [PATCH net-next v1] bpf: tcp: Support MPTCP listener fallback in
 bpf_sk_assign_tcp_reqsk()
From: netdev-bot+sashiko@kernel.org
To: jiayuan.chen@linux.dev
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, kuniyu@google.com,
 matttbe@kernel.org, pabeni@redhat.com, martineau@kernel.org,
 geliang@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 willemb@google.com, horms@kernel.org, daniel@iogearbox.net,
 john.fastabend@gmail.com, sdf@fomichev.me, martin.lau@linux.dev,
 ast@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, ncardwell@google.com,
 bpf@vger.kernel.org
Date: Fri, 18 Dec 2026 05:37:29 +0000
Message-ID: <179757224991.3147.12855490869561495199@kernel.org>
In-Reply-To: <20261217052255.182931-1-jiayuan.chen@linux.dev>
References: <20261217052255.182931-1-jiayuan.chen@linux.dev>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] bpf_sk_assign_tcp_reqsk() in net/core/filter.c checks only
  `sk->sk_type != SOCK_STREAM || sk->sk_state != TCP_LISTEN`.

--

bpf: tcp: Support MPTCP listener fallback in bpf_sk_assign_tcp_reqsk()

This patch lets bpf_sk_assign_tcp_reqsk() accept MPTCP listeners, but not
listeners created by the in-kernel PM, and it still allocates a plain TCP
reqsk. For a BPF reqsk, cookie_tcp_reqsk_init() now leaves is_mptcp at 0,
so the child falls back to TCP. The patch also removes the MPTCP listener
drop in cookie_bpf_check().

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 0b53d44f6f26d..a12d51aba9f34 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -12710,8 +12710,11 @@ __bpf_kfunc int bpf_sk_assign_tcp_reqsk(struct __sk_buff *s, struct sock *sk,
>  		return -EINVAL;
>  	}
>  
> -	if (sk->sk_type != SOCK_STREAM || sk->sk_state != TCP_LISTEN ||
> -	    sk_is_mptcp(sk))
> +	if (sk->sk_type != SOCK_STREAM || sk->sk_state != TCP_LISTEN)
> +		return -EINVAL;
> +
> +	/* PM listener is only for MP_JOIN */
> +	if (sk_is_mptcp(sk) && mptcp_subflow_pm_listener(sk))

[Severity: High]

Can a SCHED_CLS program pass the listening msk here instead of the
listener subflow?

The kfunc only checks sk_type and sk_state, and a listening mptcp_sock
passes both. mptcp_listen() calls mptcp_set_state(sk, TCP_LISTEN), and
the socket is SOCK_STREAM.

A tc program could get the msk like this:

  bpf_skc_lookup_tcp()            /* listener subflow, acquired ref */
  bpf_skc_to_mptcp_sock()
    bpf_mptcp_sock_from_subflow()
      return mptcp_sk(mptcp_subflow_ctx(sk)->conn);
  bpf_sk_assign_tcp_reqsk(skb, msk, ...)

bpf_skc_to_mptcp_sock() is listed in is_ptr_cast_function(), so its
result inherits the reference and is treated as trusted. The non-strict
btf_struct_ids_match() walks mptcp_sock -> inet_connection_sock ->
inet_sock -> sock, so the verifier accepts the msk as a struct sock *.

For the msk, sk_is_mptcp() reads tcp_sk(msk)->is_mptcp. The mptcp_sock
does not own that byte, and for a v4 msk it can lie past the end of the
object.

Before this patch, a non-zero byte there only made the kfunc return
-EINVAL. Now it leads into the new helper:

net/mptcp/subflow.c:mptcp_subflow_pm_listener() {
	return READ_ONCE(mptcp_subflow_ctx(ssk)->pm_listener);
}

An msk never attaches a ULP, so inet_csk(msk)->icsk_ulp_data is NULL.
Would this dereference a NULL pointer in tc ingress softirq context?

Would rejecting !sk_is_tcp(sk) before the sk_is_mptcp() check be enough
to tell a subflow listener apart from an msk?

>  		return -EINVAL;
>  
>  	if (attrs->mss < min_mss)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217052255.182931-1-jiayuan.chen%40linux.dev
