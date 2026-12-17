Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510218;
	b=2qU1ZiYBkCT5rcj+fD1+FhP7x2PdHlj3h2L1KtTjW2WTss6Vg0gWG36EcgZDyr1551hZ
	 jFDa4SZtFu05Ds/o2L2rfcz32kYHY9d/VTzxT0SqSgHj6oSYL7Da8kCqndRVuOTMEtg2X
	 3JNBGuHj1/WO+lMFxS+Tw+uOk8h+xyTuWx78EGp26UIYd9/nx5bJvWvVSpvxussfr8xWj
	 mRCWnFF8kAXmGI4qqaKuEQDf9Q87QSdk82GrqBa7autM9HT/BEzr9zzvcMsMjEIiuXIOP
	 4UTHy0lrqOTh7wQTaqS2nGM/DysFf2wVJoUs+k2mdEsfAY4nRAZerlWDDpNLsCwqnJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510218;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MoSM2ILVxvzl1ZM/VCTjLzyJs+7u4hn0SLfNAA+P1d4=;
	b=QuBocnUcml8RVQHi3K7Q8z+H4Lipz68TCw0LhzTzWac4WPBsZcd5IHK1tIDjDJFx6sb6
	 N7KwFc2QdYev8oscpeak8y4/mG6an6r+Mp49ODcuHXgKpzt9xQWZAMPQOpC0EGRrsLap6
	 6DvO1A3SIlPA5LiYPsBWMUD8EuzjtNK4zWHowMsLbVxVZUJ+TKn1+e+aAjHdpQ/N5Oe+C
	 56V7x+4dVyfPhIN2x32c4C9tXXLeQiDB5nIEjFMURDh7DErLHTTS7Tx6K7iGmngVL8Y+C
	 r4ttFzYZUysPn6gR4WHK967xOmwnLZnaR1kTWg1l9/+k9kuGUFk7aLnOFhmvmmiTUOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnmUdgf+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559A4606A31D;
	Thu, 17 Dec 2026 12:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnmUdgf+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59FD81F00936;
	Thu, 17 Dec 2026 12:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510217;
	bh=MoSM2ILVxvzl1ZM/VCTjLzyJs+7u4hn0SLfNAA+P1d4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lnmUdgf+uyCFm99H1iwCH0dcIPRv3vOyRM+3hrODZqlrcD7XGRdzDuI27nOwlKQyc
	 +8sTTzZdot83W5rp0zAR68qCpNa6ee2s6wHUgWVrROZNSm4CeOJ6ZzFIYiyKOgGHqF
	 3vlByHBDei1gnSulk9yMc2ZRMhdmt6ku7xYAsPN+ObESfSynrF+7zQW7th5QPKcokh
	 GNDwAOzOuVMS1AK77jzGhOL+ZIXerd7m9gpu/9tbu15bnV8SBo/xq81QOjlFafBUw6
	 UvREcS/XJNMU4wBQ3ApYC9ff7/CNbWMmgsqEuZ1FMpHGkKO8ItVQHfvjfAyeslkT2o
	 wkO9lkZIsm8mg==
Message-ID: <355afc91-f067-4c5c-be65-117b173619d0@kernel.org>
Date: Thu, 17 Dec 2026 13:23:27 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net-next v1] bpf: tcp: Support MPTCP listener fallback in
 bpf_sk_assign_tcp_reqsk()
Content-Language: fr
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, kuniyu@google.com,
 pabeni@redhat.com, Mat Martineau <martineau@kernel.org>,
 Geliang Tang <geliang@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau
 <martin.lau@linux.dev>, Alexei Starovoitov <ast@kernel.org>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Neal Cardwell
 <ncardwell@google.com>, bpf@vger.kernel.org
References: <20261217052255.182931-1-jiayuan.chen@linux.dev>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261217052255.182931-1-jiayuan.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayuan,

On 17/12/2026 06:22, Jiayuan Chen wrote:
> We are deploying BPF SYN Cookie.  The cookie in the ACK is validated
> and decoded by a BPF prog at tc, and the kernel creates the reqsk from
> what the prog passes to bpf_sk_assign_tcp_reqsk().
> 
> bpf_sk_assign_tcp_reqsk() returns -EINVAL for an MPTCP listener.
> Go uses MPTCP by default for ListenConfig on Linux since 1.24, and
> such a listener is expected to fall back to TCP when the client does
> not use MPTCP.  So these applications cannot work with BPF SYN Cookie.
> 
> With BPF SYN Cookie, SYN-ACK is not sent by the kernel and MPTCP is
> not negotiated, so the child should fall back to TCP.
> 
> An MPTCP listener can already take a TCP reqsk with is_mptcp 0.
> subflow_syn_recv_sock() and subflow_ulp_clone() check is_mptcp first
> and fall back to TCP without reading the MPTCP part of the reqsk.
> 
> So allow an MPTCP listener in the kfunc and keep allocating a TCP
> reqsk.  In cookie_tcp_reqsk_init(), leave is_mptcp 0 for a BPF reqsk
> and do not call mptcp_subflow_init_cookie_req().
> 
> Commit 84050f6a6892 ("tcp: do not pass a BPF reqsk to an MPTCP
> listener") drops the ACK in cookie_bpf_check() if reuseport picks an
> MPTCP listener, because mptcp_subflow_init_cookie_req() would write
> past the TCP reqsk.  It is not called for a BPF reqsk now, so the drop
> is not needed.
> 
> A listener created by the in-kernel PM is also an MPTCP listener, but
> it is only for MP_JOIN and BPF SYN Cookie should not be used with it.
> Add mptcp_subflow_pm_listener() and return -EINVAL for it in the
> kfunc.
> 
> Another option was to allocate an MPTCP reqsk with mp_capable 0 in the
> kfunc, like a SYN without MP_CAPABLE.  It needs a new alloc helper
> that initialises the MPTCP part for the destructor, and a check for
> !CONFIG_MPTCP_IPV6, so the TCP reqsk is simpler.

Thank you for working on this! This looks good to me for the MPTCP part:

Acked-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>


I just have a possible pre-existing issue: if it is correct, this can
then be addressed in a later patch, not blocking this one.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 0b53d44f6f26..a12d51aba9f3 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -12710,8 +12710,11 @@ __bpf_kfunc int bpf_sk_assign_tcp_reqsk(struct __sk_buff *s, struct sock *sk,
>  		return -EINVAL;
>  	}
>  
> -	if (sk->sk_type != SOCK_STREAM || sk->sk_state != TCP_LISTEN ||
> -	    sk_is_mptcp(sk))

We need to be careful with sk_is_mptcp(): it assumes 'sk' is a TCP
socket (tp). Potentially here, sk->sk_protocol couldn't be IPPROTO_TCP,
no? If yes, then we should either check the protocol, or use
"sk_is_tcp()" instead of only checking the type.

BTW I don't like this sk_is_mptcp()'s name, it should be renamed
tp_is_mptcp() I think, but it is used in a few places in TCP...

> +	if (sk->sk_type != SOCK_STREAM || sk->sk_state != TCP_LISTEN)
> +		return -EINVAL;
> +
> +	/* PM listener is only for MP_JOIN */
> +	if (sk_is_mptcp(sk) && mptcp_subflow_pm_listener(sk))

(eventually, as a follow-up, it might be good to cover this case in
prog_tests/tcp_custom_syncookie.c, no?)


Again, these comments are blocking this patch, only for possible
follow-up one.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

