Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555447;
	b=oFBDsXbrWOWS6+B2i43R5cZUPWVN3wPJWIeaLmtLi8Mo41fNzM/3fLtdv7Lq/Efi95oz
	 whHUd1SLCmE+/zBmRW+TjE/ygk6THNLtYhfwSmGKb3Wp3q5jBVIeuLyfPLYgUCcIV+maI
	 Wapg3ZF4CLUJY/RtyhgM4l1OYny+Fxp+9drdEymCuuEvGf08sl2W2PzZWaYCgwkkINKqr
	 vSoVXXoHgZGSEJzwe6s0sqDN2GRVvnzYmg8R+wbKYJwNlYYoEAgkKAP4wNiu5LQtEzhXd
	 G4HFx/G6FoIOMJF4FwzglyZirR3ecfFWL4bJu+PHvjLNE2kwjlY8ajS5wb9xt3k/z4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555447;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Et6xUVZDHd5eKBaF3BM3D/PIDvwDSG6177Ei7gMZvVI=;
	b=daorndTTHIqATX3Z3LspS2HtlycBgnyDIbPnNRqE3PeP4PS8Odgpbgy9t0cfNruuItls
	 4lV8iu1hfm/TetE0i9MsLlzotAH4prdeE0FJnSYxYIpHKAciGO55LEIpZHX/OC5SszDz7
	 voR8zJTANxt8axx3h0BqXiWTOhOOVMxsXnOXlzXF26U5kvTJgFQAs2hp9oIfCQZniFjKI
	 f8WG1N0FSHPR62ADGUywT0ZjM7aux//MiytT0I1jqym2L5x349Wi+6H3khBlbc6RRmvOU
	 bUZjBxSytovxu2sRcFps41vU+1QmmDI40976+LhW1cq+hW6OCNSdRbFktJTFq/ORKDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCcwyGl3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D8B606A31D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 00:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCcwyGl3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1F221F000D9;
	Fri, 18 Dec 2026 00:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555447;
	bh=Et6xUVZDHd5eKBaF3BM3D/PIDvwDSG6177Ei7gMZvVI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mCcwyGl3Ty2/j+V5l4SGZ5Znf0tFMAhZ1FoQNqEXbzt8C5+rlaBtRPVxSvb1D9G/f
	 ndG6CHINnGzl3ml+6GrHxrXKzDf7pgvdxCnPehBjzTgRdsyJgs/6Ldyqxik4sabzgo
	 Y0UdatJ00877hcsrVWF/eKJFkYMjMKyuICHORBgGwRu5bC37sjaxz+uyYSCb5ToVaQ
	 2iQFLNuPdvH47YwJrAjZkXzR244uQrfMp27pn63w9eBVmeIW1kBzdg7jMCzzgaqR9w
	 CltGmw4BTszSOANFAL8mJacpHHalz2XwIyPlQhaVO57oY6/+CQn3czTnluJCgotB4g
	 QJuSc9RaPEKqg==
Subject: Re: [PATCH mptcp-net v5 06/12] mptcp: pm: userspace: no ID0 exception
 for RM_ADDR
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 18 Dec 2026 00:57:26 +0000
Message-ID: <179755544653.3145.14038241104220710815@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-6-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-6-df1a58dd66f9@kernel.org>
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

- [Low] This patch removes the ID0 special case from
  mptcp_pm_nl_remove_doit() in net/mptcp/pm_userspace.c.

--

mptcp: pm: userspace: no ID0 exception for RM_ADDR

This patch drops the ID0 special case from the userspace PM REMOVE
command. It relies on an earlier patch that adds the initial ID0 address
to the local addr list when the connection is created. After this change,
ID0 is removed the same way as any other ID.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 4811de67b3b13..caaba143f8e40 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -278,37 +278,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	return err;
>  }
>  
> -static int mptcp_userspace_pm_remove_id_zero_address(struct mptcp_sock *msk)
> -{
> -	struct mptcp_rm_list list = { .nr = 0 };
> -	struct mptcp_subflow_context *subflow;
> -	struct sock *sk = (struct sock *)msk;
> -	bool has_id_0 = false;
> -	int err = -EINVAL;
> -
> -	lock_sock(sk);
> -	mptcp_for_each_subflow(msk, subflow) {
> -		if (READ_ONCE(subflow->local_id) == 0) {
> -			has_id_0 = true;
> -			break;
> -		}
> -	}

[ ... ]

> @@ -351,11 +320,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
>  
>  	sk = (struct sock *)msk;
>  
> -	if (id_val == 0) {
> -		err = mptcp_userspace_pm_remove_id_zero_address(msk);
> -		goto out;
> -	}
> -
>  	lock_sock(sk);
>  
>  	spin_lock_bh(&msk->pm.lock);

[Severity: Low]
Is the claim in the commit message accurate in every case?

  "the initial ID0 address is present in the local addr list when the
  connection has been created."

The ID0 entry is only added in one place, mptcp_pm_userspace_created(),
called from mptcp_pm_new_connection(). It can fail silently:

net/mptcp/pm_userspace.c:mptcp_pm_userspace_created() {
    ...
	entry = sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);
	/* Fine not to handle the ID0 case in memory pressure */
	if (!entry)
		return;
    ...
}

sock_kmalloc() can return NULL if the GFP_ATOMIC allocation fails. It can
also return NULL if sk_omem_alloc is already close to optmem_max.

When that happens, the initial subflow with local_id 0 is still alive.
However, MPTCP_PM_CMD_REMOVE with loc_id 0 now goes through:

mptcp_pm_nl_remove_doit()
    mptcp_userspace_pm_lookup_addr_by_id(msk, 0)  -> NULL
    goto out  -> -EINVAL, "address with id 0 not found"

No RM_ADDR(0) is sent. Before this patch, the removed
mptcp_userspace_pm_remove_id_zero_address() looked for local_id == 0
in the subflows and never used the list, so it would still send
RM_ADDR(0) in this case.

The notes below the '---' line mention this limitation, but those notes
are dropped when the patch is applied. The code is also unchanged at the
end of the series. The later "mptcp: pm: userspace: drop
delete_local_addr helper" patch only adds the local_addr_used decrement,
so no later patch adds a fallback.

Could the commit message describe this behaviour change, since it carries
a Fixes: tag and may be backported? Alternatively, should
mptcp_pm_nl_remove_doit() fall back to the subflow scan when no ID0 entry
is found?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9%40kernel.org
