Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490127;
	b=kKwmFiDCmh7h3CH6cVDtxtlLANcMhWEI9HZCVc+Jmj3Egx/RHVFT5fe5spNZWDCnBUKL
	 n8NMVqC38FL9pfPIOfaZlWiyWU45IZDsqnES3UBJsft47kYGlGb6rIRUp5qkZHzQVYcTK
	 fPRZDpszn2dF5nlJeI7tzsOU/utxdSm055maptIprq4RWRsbc+uG2JeFnU4EEl3EV/Omg
	 pF7i9ZCuynouhkArKWCnmDwBgJAIPOCN15mS0xu8EckWxxdwFt9s8mXo12oum/6k/Dsda
	 gkggdp4tcOgAUXQeo98/tRODQiv7Sl7Z+zLKoVk5C+phPGlUBO8t9bNZC60tIHbxRJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490127;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vnNQatvDEwoye5Ln2GpeiT+ZrBJu+3onDVBDYU5c9fc=;
	b=I0FjlB6jiRfnBVqt3EB3ONROYcchS+bh66BgblyFVy+V/Fx1Afbh1xwnJ3Dvlq0HQ+KJ
	 M95RLXeTFkpOi/exTlNOZ8LqYN38LsNQW1XLQmE7Uk5PDFNukOa5xZJsJ9P73oFPG3W0u
	 GUQakuAf7WSt7/QlfcWZZbsrdQz66KM1CpjaJ3R+LzIjnVvj+lUI4+0MYjWXqku9O+xuP
	 XX+4RPdyzUT+OYnvdEIiuHE5WXqD/6h+W3WREhb6lUdUaCK/0TNpM3hbIUJWzOqBJLK8E
	 xzRCTrY4h+QZgjlsv7156ThxNNvvgZ9g6Pti1HYvla5sU/7voIZk50wqRMUoa71XzNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYyssSfA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987CD606A32C;
	Thu, 17 Dec 2026 06:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYyssSfA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3FED1F00936;
	Thu, 17 Dec 2026 06:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490127;
	bh=vnNQatvDEwoye5Ln2GpeiT+ZrBJu+3onDVBDYU5c9fc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fYyssSfAagwoT6r4IXaClfqY0OBjeV7KebYZE88wHZlMgeJBKyZ1ydTiIvm1MhJhu
	 UQzXo7862HcfJfdvQ0G0dugP6CPSLhzLGPFkd+pOIKS5GGVhvssd6JTBpH71dpuMkB
	 DYKy/hq8E7FAFSYicQFirXkqnVbZXfmTjuP60hge3+yMdwe8YWG+F5dxw0KSAL9KQJ
	 7smUPzkv98Di+A/0Mj61xv/4P7BbAKBNWu9hKZ7y3SNX5DVM2q8EszBQQIpDMsDhDy
	 mNLndv5m02e5cJ5uNDjwI8k7ytCVpiRCAEzxnWhwNyQ5zHq0CEsLCDYbTShZY+7Um0
	 dIqDslDEBdjXw==
Subject: Re: [PATCH net-next 07/13] mptcp: don't charge a subflow twice when
 it joins during accept()
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev
Date: Thu, 17 Dec 2026 06:48:46 +0000
Message-ID: <179749012621.3147.13454481293626752962@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-7-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-7-93da7d8d2e37@kernel.org>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In net/mptcp/protocol.c, mptcp_graft_subflows() now skips
  mptcp_charge_subflow() for any subflow whose ssk->sk_memcg is already…

--

mptcp: don't charge a subflow twice when it joins during accept()

This patch makes mptcp_graft_subflows() skip subflows that already have a
memory cgroup. Those subflows joined after __inet_accept() and got the
memcg from mptcp_finish_join(). The goal is to stop mptcp_charge_subflow()
from charging their socket memory a second time.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index aa4472ff52136..394acacf2deca 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -4541,7 +4541,8 @@ static void mptcp_graft_subflows(struct sock *sk)
>  		if (!ssk->sk_socket)
>  			mptcp_sock_graft(ssk, sk->sk_socket);
>  
> -		if (!mem_cgroup_sk_enabled(sk))
> +		/* Got the memcg when joining: its memory is already charged */
> +		if (!mem_cgroup_sk_enabled(sk) || mem_cgroup_from_sk(ssk))
>  			goto unlock;
>  
>  		__mptcp_inherit_cgrp_data(sk, ssk);

[Severity: Medium]
Does this skip also drop the kmem charge for the subflow's struct sock?

mptcp_charge_subflow() does two things:

net/mptcp/protocol.c:mptcp_charge_subflow() {
    ...
	mem_cgroup_sk_inherit(sk, ssk);
	if (amt > 0)
		mem_cgroup_sk_charge(ssk, amt, gfp);
	kmem_cache_charge(ssk, gfp);
    ...
}

This patch is meant to remove the duplicate mem_cgroup_sk_charge().
However, the skip also bypasses kmem_cache_charge(ssk, GFP_KERNEL |
__GFP_NOFAIL).

The join-time path does not seem to make up for it. When accept() owns
the msk, the joining subflow is handled in softirq:

subflow_syn_recv_sock()
  mptcp_finish_join()
    mptcp_sock_check_graft()
      __mptcp_inherit_memcg(sk, ssk, GFP_ATOMIC)
        __sk_charge(ssk, gfp)
          mem_cgroup_sk_charge()      <- uses ssk->sk_memcg
          kmem_cache_charge(ssk, gfp)
            memcg_slab_post_charge()
              __memcg_slab_post_alloc_hook()

__memcg_slab_post_alloc_hook() starts with:

	objcg = current_obj_cgroup();
	if (!objcg || obj_cgroup_is_root(objcg))
		return true;

Outside task context, current_obj_cgroup() only checks int_active_memcg.
Nothing under net/ calls set_active_memcg(), so it returns the root
objcg. Nothing gets charged and no objcg is recorded.

The struct sock was allocated by sk_clone_lock() with GFP_ATOMIC in
softirq, so it was not charged when it was allocated either.

Before this patch, a subflow that joined between the end of
__inet_accept() and mptcp_graft_subflows() still went through
kmem_cache_charge() in the context of the task calling accept(). That
charge was not a duplicate, because no objcg had been recorded yet.

With this patch applied, does that subflow's struct sock ever get charged
to the server's memcg?

If not, the new comment ("its memory is already charged") is only true
for socket buffer memory. kmem_cache_charge() ignores objects that are
already charged. Could the skip path still call it, and skip only
mem_cgroup_sk_charge()?

Subflows that join after mptcp_graft_subflows() already missed this kmem
charge before this patch. Should the join path itself charge kmem against
ssk->sk_memcg, for example with set_active_memcg()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37%40kernel.org
