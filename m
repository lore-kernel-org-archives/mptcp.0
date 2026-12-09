Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774683;
	b=orJxQw6RneJwZjCmW877IUjGIoWyNd/8GQcdkw8XQWDKyaXYmOqzp+re2fRMczcY+3EF
	 jlSsxAtZb7hRy9gCGGW1jWGnoLLs3Beu5FylZrh478hRlBjxUoI4eY0q4WAO3mPE6UdKp
	 odGk2CHHhzMBI/dvYKqSEmpEKcx4NREI9O4zbvMlcme3GRPKHrkjs0vkzVTIhTumrusQf
	 zjn3gXdRzPbLdMMejqCkJf6feJsNShjFEr0cAy3dyS+TQS2J2saQOPJWHvB8+I3JgEp+7
	 4KRgcWWgFooBeRAQs3pxhTt3U2CYrOhBOeIsKyul7+X+kbSnR6egxHhWsTf8dNbIe2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774683;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WB1k8Hcw3XDK3ADAuN13RjDz14Xp3DwuJG5usn3gDmE=;
	b=GkY0VPFKZbthChIpszrGmBzVP1LKW/2jJ0eRfksf/C9eTtle/ocsOPLAzKC7bwfxAbUp
	 ZbglVZ/TCTT7CRzPH6Sus5eCG710PNEsaqUgQxAtN+dec7/+aMDDI+WReQG+7VzCnvs1Q
	 fBmybMaZhLACeEaJN9LBNOkpQgrtT09W/xcm4THyadoJ/DjT+zAyBigoEzg22FZtQyTE4
	 zISPxhspdrHNRuHqdbTU5B5ZjYv6sm1MTrM7Sp/57MQOc03Ds071ePTzC3fmuMPfnkZvN
	 aStVjNcVN/IyQLhY8cfwGrgMdiVy8cIVkAWovKh9UIomhXVc7wmCah+nPEDbcKkPCgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3E9FRAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04E7606A32D;
	Wed,  9 Dec 2026 00:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3E9FRAv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F370C1F0092B;
	Wed,  9 Dec 2026 00:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796774682;
	bh=WB1k8Hcw3XDK3ADAuN13RjDz14Xp3DwuJG5usn3gDmE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=j3E9FRAvMRk2aLpGhJ8ohVHZHH2xzJ5eI3jgqARUM9yIFD9GcsOi5iZdkKxixr9I2
	 7nrca+R/VnSU+A8cmoeo7pNPu3KkSPZ/U2D4dnVkYOU0PEUGl4RDl4jIaV4MeJxLtQ
	 qPvPxcJwf7EfAbP+8/kTwILmK1k5io/r5ELMmk3jVO9/wSLvAFquaPn+V6UI+NIF9U
	 iWfDJLufvy52o/XY83neiJBi0RU/mZLbeFP7fVJQWYRmuEE9JEAIdpoIxOGygLPV/7
	 ltygCs/IdqSLV9B5X7ezuG70tXQjpATScM8WkJ4wGSjRqGY1vvS9sY79vRDnB1HWJd
	 y77t46NfgKEzQ==
Subject:
 Re: [PATCH net v2] mptcp: pm: keep port-specific endpoints from becoming ID 0
From: netdev-bot+sashiko@kernel.org
To: kyuwon.cho@skku.edu
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, kalpan.jani@mpiricsoftware.com,
 wpasupplicant.patchew@gmail.com, sashiko-bot@kernel.org,
 netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, mptcp@lists.linux.dev
Date: Wed, 09 Dec 2026 00:04:41 +0000
Message-ID: <179677468152.3148.12515911186153492205@kernel.org>
In-Reply-To: <179654229702.483753.14916978481562491065@skku.edu>
References: <179654229702.483753.14916978481562491065@skku.edu>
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

- [Medium] The patch makes ADD_ADDR and RM_ADDR disagree on the ID of a
  port-bearing endpoint.

--

mptcp: pm: keep port-specific endpoints from becoming ID 0

This patch makes the in-kernel path manager use port zero for MPC endpoint
lookups. It also rewrites an endpoint's ID to 0 only when its port is zero.
The aim is to stop the PM from creating a port-bearing ID 0 ADD_ADDR entry
that the ID 0 removal path cannot match.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index f7396628490e3..0c16812c4d366 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c

[ ... ]

> @@ -368,7 +369,7 @@ static void mptcp_pm_create_subflow_or_signal_addr(struct mptcp_sock *msk)
>  
>  		/* Special case for ID0: set the correct ID */
>  		endp_id = local.addr.id;
> -		if (endp_id == msk->mpc_endpoint_id)
> +		if (endp_id == msk->mpc_endpoint_id && local.addr.port == 0)
>  			local.addr.id = 0;

[Severity: Medium]
With this port check, a port-bearing endpoint whose ID equals
msk->mpc_endpoint_id is now announced with its real ID. Does the reverse
mapping still agree with that?

mptcp_endp_get_local_id() only compares IDs:

net/mptcp/pm_kernel.c:mptcp_endp_get_local_id() {
	return msk->mpc_endpoint_id == addr->id ? 0 : addr->id;
}

The RM_ADDR and rm_subflow lists are built with this helper in
mptcp_pm_remove_announced(), mptcp_nl_remove_subflow_and_signal_addr() and
mptcp_pm_flush_addrs_and_subflows().

The IDs can match because msk->mpc_endpoint_id is not reset on flush:

- mptcp_pm_flush_addrs_and_subflows() refills id_avail_bitmap and clears
  local_addr_used, but leaves mpc_endpoint_id unchanged.
- MPTCP_PM_MPC_ENDPOINT_ACCOUNTED stays set, so mptcp_mpc_endpoint_setup()
  does not run again.
- mptcp_pm_nl_flush_addrs_doit() resets pernet->next_id to 1.

Consider this sequence:

1. The portless MPC endpoint IP1 has ID 1, so mpc_endpoint_id = 1.
2. The endpoints are flushed. mpc_endpoint_id stays 1.
3. A signal endpoint IP2 port P is added and gets ID 1, either reused or
   set explicitly. In mptcp_nl_add_subflow_or_signal_addr(), mpc_addr.port
   is now 0. As a result, mptcp_addresses_equal(addr, &mpc_addr,
   addr->port) is false and mpc_endpoint_id is not updated.
4. mptcp_pm_create_subflow_or_signal_addr() sends ADD_ADDR with ID 1,
   because local.addr.port != 0.
5. Endpoint 1 is deleted.

In step 5, mptcp_pm_remove_announced() does:

	list.ids[list.nr++] = mptcp_endp_get_local_id(msk, addr);

This yields 0. mptcp_pm_announced_remove() matches on address plus port,
so it still finds the anno entry, and RM_ADDR goes out with ID 0 instead
of ID 1.

Would the peer then keep remote ID 1 (IP2:P) and its subflow, and close
subflows with remote_id 0 instead?

Locally, mptcp_nl_remove_subflow_and_signal_addr() passes list.ids[0] = 0
to mptcp_pm_rm_subflow(). Can that close the initial subflow (local_id 0)
and leave the JOIN subflow on IP2:P (local_id 1) open?

The flush path builds alist and slist with the same helper, so it looks
like it behaves the same way.

Before this patch, ADD_ADDR and RM_ADDR both used ID 0 in this sequence.

Should mptcp_endp_get_local_id() apply the same port check? Alternatively,
mpc_endpoint_id could be reset on flush, as
mptcp_nl_remove_subflow_and_signal_addr() already does for a single
delete:

	if (msk->mpc_endpoint_id == entry->addr.id)
		msk->mpc_endpoint_id = 0;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179654229702.483753.14916978481562491065%40skku.edu
