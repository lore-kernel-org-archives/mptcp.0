Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644869;
	b=XXaWJUci0LtcXeOGmKKrc8kuMLzq3smJTcGRXIyvpZYF8g1rrdn+/YhgoPMjpyMboTck
	 SUmeIy48Ir97A9m/VPIppxEyHy7uL8nf8t8qNI2cwDx295M5H0S0XZR18HOAJSq1J8VB6
	 HSmYrq3VacHGuHFg8WvX3hLL5vxWVVBRTKHLnMQpEaFsQp1AGJQF4NcIY66dWZF2qsfmU
	 R/zSaz1Wroezy7k2MCteg+L47JclIPo/xKN4tpkrIrrEOc6dw1WPV5DN8kj0ENoYudz6w
	 dgXXwcVTnGR5nfs4EV6eOsz6O/gyrbbSLxML6zx8NAmH82AqYwS3m1RvsF2ELTZOIPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644869;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bM2METZc7cDNNYBgHzYQJ2LPCBENSWYvxBZjfSbqUFw=;
	b=vaM2G/XoCUNZDShiqByZc4tlS8ZFcAbgwBi8eHG9UesP5CubWlrxo6/bGuVra6XzBmuy
	 96Mm/PxcLxk4zOERLR7LSxcFuqYrKR84TbDS99cGP0PDrsSf2aM46XnBz+fGJZDY8uijQ
	 63JJJ+l40A/nsZoRQC9FFUKN/sUSCddpJOZorPzQkqoSg0ZjdhxSRrvAx6hgMCaIhf7QP
	 AHWo3JiVrBwarXgb3mCo582QSgNAegp5++OTsVs2N6rXevezL4MonsxvFGSPlsf+atM+i
	 p/OMO7G5uKwiHMdvHaguQdAKyY6o8WsjwX7VjxUyWahBXK3ewn9CWigWDP/s2VKnS7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR6WSOmp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DB0606A683
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 15:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR6WSOmp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB4181F000D9;
	Wed, 30 Dec 2026 15:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644869;
	bh=bM2METZc7cDNNYBgHzYQJ2LPCBENSWYvxBZjfSbqUFw=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=SR6WSOmpMAmsT9Z1EeoKJqnUF6++d9h4n0+LSfMVic1oG/rhdM4ArKHeN9b7e3aZW
	 ZcsunbG37L/kiMzCVlJmeSoCC0SE3xGvDH2rVMAoO+CDGgzjsm632LOqvQVDD5EYJk
	 SWofyhhqLv+C2FRVV38AaZWX347CeH6e+sFJ7nZ0BAdeaTTsWLFcjUWR11MAvxkDeM
	 yXOVv0hx8uhjctjZQ3v+AHwpwdSesZhS5G2AFDrR9mWzHzp+mMsVOeD9qUULHwexHr
	 sh4hv73V0gi/CcKkkBuaoLqUNgsmzlvlhix6ky33sPK58WoP0CO5DIWxpPNqtGpj8m
	 K9zBYO+QR2ayw==
Message-ID: <be9885b3-db28-4591-aca8-c1b00cd4edab@kernel.org>
Date: Wed, 30 Dec 2026 16:34:26 +0100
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
Subject: Re: [PATCH mptcp-next v2 2/3] mptcp: sched: change scheduler sysctl
 atomically
Content-Language: fr
To: Gang Yan <gang.yan@linux.dev>
References: <20261230151358.573405-1-gang.yan@linux.dev>
 <20261230151358.573405-3-gang.yan@linux.dev>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261230151358.573405-3-gang.yan@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Gang,

On 30/12/2026 16:13, Gang Yan wrote:
> From: Gang Yan <yangang@kylinos.cn>
> 
> The per-netns scheduler name is stored as an inline char[] buffer and
> updated via strscpy() from the sysctl handler. A concurrent reader (e.g.
> mptcp_init_sock() resolving the default scheduler) can observe a
> half-written name. This is only possible with BPF schedulers: without
> them, "default" can only be replaced by "default". READ_ONCE() does not
> help here as it cannot read a multi-byte string atomically.

Thank you for the new version.

Just a quick comment, I will review that properly after Clashiko's pass.

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index dee231980828..0380932f3983 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -846,7 +846,7 @@ unsigned int mptcp_stale_loss_cnt(const struct net *net);
>  unsigned int mptcp_close_timeout(const struct sock *sk);
>  int mptcp_get_pm_type(const struct net *net);
>  const char *mptcp_get_path_manager(const struct net *net);
> -const char *mptcp_get_scheduler(const struct net *net);
> +struct mptcp_sched_ops *mptcp_get_scheduler(const struct net *net);

While at it, we should move this one (I can do that when applying if
there is nothing else).

>  unsigned int mptcp_add_addr_v6_port_drop_ts(const struct net *net);
>  
>  void mptcp_active_disable(struct sock *sk);
> @@ -892,6 +892,9 @@ int mptcp_subflow_create_socket(struct sock *sk, unsigned short family,
>  void mptcp_info2sockaddr(const struct mptcp_addr_info *info,
>  			 struct sockaddr_storage *addr,
>  			 unsigned short family);
> +/* the default scheduler, used as the per-netns default and fallback */
> +extern struct mptcp_sched_ops mptcp_sched_default;
> +

And move the new line above (and remove the comment I guess).

>  struct mptcp_sched_ops *mptcp_sched_find(const char *name);
>  int mptcp_validate_scheduler(struct mptcp_sched_ops *sched);
>  int mptcp_register_scheduler(struct mptcp_sched_ops *sched);
> diff --git a/net/mptcp/sched.c b/net/mptcp/sched.c
> index 4b5b0ae29025..64ed73c24090 100644
> --- a/net/mptcp/sched.c
> +++ b/net/mptcp/sched.c
> @@ -40,7 +40,7 @@ static int mptcp_sched_default_get_retrans(struct mptcp_sock *msk)
>  	return 0;
>  }
>  
> -static struct mptcp_sched_ops mptcp_sched_default = {
> +struct mptcp_sched_ops mptcp_sched_default = {
>  	.get_send	= mptcp_sched_default_get_send,
>  	.get_retrans	= mptcp_sched_default_get_retrans,
>  	.name		= "default",

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

