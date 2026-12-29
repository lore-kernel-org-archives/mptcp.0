Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567739;
	b=rQ19bAo1nMnw0TvkbsLHAED53+jyKvcIqxOSl/jVGsW0zJ++PSt/KFsv7VudUd8ceNL/
	 7aFr+ihyHeFKrkShDBdvFElyRv33UhBockAJAdiVHaI+fF1UxOYisqridv086ClJj6iC6
	 v0CB6IssYUrw5EXiB0Q4C3MNX2R4MnZ5osvcLIcte4lkoaiZKNRLUowZmz91mNuzCAUfo
	 Ua3Cv9mWy/H4g+bXhDkVIKkAnOAuEGtmuQcrtkZQDQlTcJCnR85kszXJGfPOyPTYhWNgS
	 f9sAz3YbHP3cRGKz0SGowFdSlgw5y3MfJXavJfh6QbZy/j3D5+ykK0LJCo1cmDWSH/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567739;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iCPtWDxWKWedngx1MYRs+Sei78wLRBHoLz5WcOzw84U=;
	b=NY/lkfyWBQPN7i6XiVmUFHoMLWTCtAPZ571suJ6DKS5a+B/OJrVrNJFNm/VRaCaU12W1
	 2EM4h6w4BKp2mo5FTtcmdLVJ8vkFfd9/SkHmlqHnqf3JgVPpGsZAe3yGmcBD9oiFCsFro
	 hoQxcr+5TUfSd7trRdg0ahtjLZTeE2izDHx+cvq6uoKY3Gr36n9B809N4T+P6o6fmMhX9
	 RaIgKq/aD5Yvu6PnQhCH7At+uOVRH/cdoeUjRBNxk4BUH1fx+JhS5VP4ZCfzVWakUMx+3
	 ois2MPZD2+YjCu4dSTp6ki5QfG5jUAf5IgRJDBnqpNJXWksWlMsCIZ2ych/6GZ0le8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Coc/gCNH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C621A606A6A8
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 18:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Coc/gCNH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85D41F000DA;
	Tue, 29 Dec 2026 18:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567739;
	bh=iCPtWDxWKWedngx1MYRs+Sei78wLRBHoLz5WcOzw84U=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=Coc/gCNHpElNx4ZRP4lu5U+gLseNtOyuMQ/rrlfHlXVbqgCGD9K8jPKIYdpJoMQtO
	 LJxL3tNxEN/ft7AtNb+gVumk0Xe21GH6cePMp0Psm82dMYCkZxt8dD044zL7yvyB14
	 bAGGjASClP77YCxW9G2mQn2Fm0stZRXGy7myG7lIuHPMDtC5Qcq+29Yn/FUrCGKY8a
	 cjqkXifse1tTFn2Ys1LarfpUCajBGSBG1CPgNnYsdXxZ7ppMbHskSnjOnuwRSaYi1m
	 99BrkZx23h35TVluKViim0O+NppM34yzNPbsINUonXumBLtYWe5Y36wNJAV8bGdvfg
	 T3L5Cu107jK7Q==
Message-ID: <eb505230-8c74-4f1b-95c6-9acb9034e88c@kernel.org>
Date: Tue, 29 Dec 2026 19:08:57 +0100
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
Subject: Re: [PATCH mptcp-next 2/2] mptcp: sched: change scheduler sysctl
 atomically
Content-Language: fr
To: Gang Yan <gang.yan@linux.dev>
References: <20261223075540.102789-1-gang.yan@linux.dev>
 <20261223075540.102789-3-gang.yan@linux.dev>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261223075540.102789-3-gang.yan@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Gang,

On 23/12/2026 08:55, Gang Yan wrote:
> The per-netns scheduler name is stored as an inline char[] buffer and
> updated via strscpy() from the sysctl handler. A concurrent reader (e.g.
> mptcp_init_sock() resolving the default scheduler) can observe a
> half-written name, which is also flagged by KCSAN. READ_ONCE() does not
> help here as it cannot read a multi-byte string atomically.

Can you please add that this is only possible with the BPF schedulers?
Without them, "default" can only be replaced by "default".

Also, do you have the KCSAN report? If yes, can you please add it here?
(decoded stacktrace) If not, I think it is better to drop this part of
the sentence to avoid confusions.

> Following the tcp_congestion_control() model, store a pointer to the
> immutable struct mptcp_sched_ops instead of the name string. A pointer
> store is a single atomic word, so readers always observe a consistent
> value, and mptcp_get_scheduler() can now return the ops directly
> instead of going through mptcp_sched_find() again.  As for
> tcp_congestion_control(), an unregistered scheduler stays pinned by
> the netns default and keeps being selected until the sysctl is
> rewritten or the netns is destroyed.

That's fine, but it might be surprising when working on a BPF scheduler:
after having replaced it by a new version with the same name, the new
sockets continue to use the old one, until the sysctl is set again. Is
there something written about that in the docs for TCP CC? (I didn't
check.) If yes, maybe we should do the same in the "scheduler" entry of
Documentation/networking/mptcp-sysctl.rst?

> Note that selecting a scheduler
> now pins its provider for the lifetime of the namespace -- the module,
> or the struct_ops map for a BPF scheduler: it cannot be unloaded
> until the sysctl is rewritten or the namespace is destroyed, and the
> initial namespace is never destroyed.
> 
> Fixes: e3b2870b6d22 ("mptcp: add a new sysctl scheduler")

(Same, can be dropped.)

> Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/626

Better to use Link: and use Closes when the PM part is fixed as well.

(...)

> diff --git a/net/mptcp/ctrl.c b/net/mptcp/ctrl.c
> index 11472e20fa6f..b0deb1651550 100644
> --- a/net/mptcp/ctrl.c
> +++ b/net/mptcp/ctrl.c

(...)

>  unsigned int mptcp_add_addr_v6_port_drop_ts(const struct net *net)
> @@ -113,23 +121,34 @@ static void mptcp_pernet_set_defaults(struct mptcp_pernet *pernet)
>  	pernet->allow_join_initial_addr_port = 1;
>  	pernet->stale_loss_cnt = 4;
>  	pernet->pm_type = MPTCP_PM_TYPE_KERNEL;
> -	strscpy(pernet->scheduler, "default", sizeof(pernet->scheduler));
> +
> +	if (bpf_try_module_get(&mptcp_sched_default, mptcp_sched_default.owner))
> +		RCU_INIT_POINTER(pernet->scheduler, &mptcp_sched_default);

Note that the default scheduler is always built in, like Reno with TCP:
no need to take a reference on it, and pernet->scheduler is never NULL.
The checks for NULL, and the new error path in mptcp_net_init(), could
then be dropped.

(...)

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index f9853860ed60..c8e5b5c72fa8 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h

(...)

> @@ -1197,6 +1197,8 @@ int mptcp_pm_remove_addr(struct mptcp_sock *msk, const struct mptcp_rm_list *rm_
>  
>  /* the default path manager, used in mptcp_pm_unregister */
>  extern struct mptcp_pm_ops mptcp_pm_kernel;
> +/* the default scheduler, used as the per-netns default and fallback */
> +extern struct mptcp_sched_ops mptcp_sched_default;

(Detail) This is in the "path manager" section: can you please move it
next to the other scheduler declarations, i.e. before mptcp_sched_find?

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

