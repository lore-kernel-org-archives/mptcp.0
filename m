Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797766744;
	b=x0n3ypwi7sHkzC3kjfn7KUuxW7ocFKGJmNHYHEt58XO1e55cexBSRoL46Yw5WVYKUUcv
	 sBVF6CRpPE72R0XYzlnRGqO+oYxa3aL+FT8bw3M3XvyI0/GdBaAQhxpiFSFACRtB8Oo1K
	 iwo4J79uYPVHSGe7aMtnq0AGX6PsiyOR4HcOSI5gAps1ben1qME0bzt1hPCC8CtH4OE2f
	 DQlgeWhtdELUDSetyeDd7MXtRmf9my/WcJilthgKBOvVeIKz+f1mbsP5XH4VIztIUVkt2
	 iLwGSk1FroD+8YI9Hfc7KMQHogSKufztaiwbkBeC6uRysdxxzZ4r7lGKHcM590Sym1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766744;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7MexrUNXbx0oyM8MLDpnXADdzKmci9h/kUrxPhXVP+I=;
	b=saxKxRaKC7xUU2lwg+bfmL5ePZ1Tw4HbUTdQ6kdbEmoS8kfWVVnY3fUqs94TJZpbtOib
	 D6jdEnf8HY76fperjRfm6aWcbyNdSabaKU1BEyxyHmdNk/ieqmT6ZvFM/LxZWKyiyFf3q
	 0rMsMi2VimqZ8UXMgzVc/8vi7icaRb5O/eBzUv0+75fNLVuf7vfaFuw//uUC95yTx1RA/
	 I227YXtbssEqfJfYLTZeOsywdfXVl19EzD1vVbYLSg7exoceBlOnVChUl0ZGvsxIeRjLx
	 pBKLHYuD7r+NNgZ1L4TDdL5hMdfnatcIOnLI8EEqMD+Z4G6HQiLwwg6T4CLjZ8pUaAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fG+rmOHh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6B7606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fG+rmOHh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8B7A1F000DE;
	Sun, 20 Dec 2026 11:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766744;
	bh=7MexrUNXbx0oyM8MLDpnXADdzKmci9h/kUrxPhXVP+I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fG+rmOHhNeIuK12gSsAcv4rE4FJHA45R8HBUi7LsYwpWgUehZekrVPiBUzep4DCan
	 UOV7NoFwtUSo9Hfd2+8lvbnHI7XimPFpCtHdleRWAOY4LDRViiYYoCUFyol/Pra34Q
	 dswTR4KjDFEyhnjRaZlE3tqdoZvwHQgD/Jf3Y/miWlx99eH52XjN3Ul3dn77SV56ge
	 uhHVgQDpEyPWm2U+WyJ6/wMRgYAppQyoDpL65aFpdoALXroqDoCoXXVyNwvdxbByVV
	 7Qzz/13XndGQMsibpVsWm2TdlVf/53qgiUBUNjj/1n9qqcaiW9KirISCrt7dbugKGG
	 ceER61oo6dPHg==
Subject: Re: [PATCH mptcp-next mptcp-net v6 09/15] mptcp: pm: userspace:
 decrement local_addr_used when remove
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sun, 20 Dec 2026 11:39:03 +0000
Message-ID: <179776674342.3145.6422243695426513182@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-9-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-9-97023dab5c3e@kernel.org>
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

- [Low] This patch adds `if (!is_init_id0(match))
  msk->pm.local_addr_used--;` to `mptcp_pm_nl_remove_doit()` in…

--

mptcp: pm: userspace: decrement local_addr_used when remove

The patch decrements msk->pm.local_addr_used in mptcp_pm_nl_remove_doit()
when an address entry is unlinked from the userspace PM list. The initial
ID0 entry is skipped because it is not counted.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index fa9ceecd0b3af..4be69069339fc 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -325,6 +325,8 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
>  	}
>
>  	list_del_rcu(&match->list);
> +	if (!is_init_id0(match))
> +		msk->pm.local_addr_used--;

[Severity: Low]
This patch carries a Fixes: tag for 77e4b94a3de6 ("mptcp: update userspace
pm infos"), so it may be picked up for stable. Should the commit message
list the earlier patches in this series that it depends on?

is_init_id0() is added by "mptcp: pm: userspace: properly handle the ID0
case". It does not exist in trees selected by the Fixes tag, so this patch
will not build if it is cherry-picked on its own.

The decrement is skipped for the initial ID0 entry. That only balances
with the conditional increment from "mptcp: pm: userspace: ID0 is not part
of local_addr_used":

net/mptcp/pm_userspace.c:mptcp_userspace_pm_append_new_local_addr() {
    ...
		/* The initial ID0 is not counted, like with the in-kernel PM */
		if (!is_init_id0(e))
			msk->pm.local_addr_used++;
    ...
}

Without that patch, the increment is unconditional.

Without "mptcp: pm: userspace: no ID0 exception for RM_ADDR", this list
path never sees ID0 at all. mptcp_pm_nl_remove_doit() sends id_val == 0 to
mptcp_userspace_pm_remove_id_zero_address() first.

The other patches in the series ("no ID0 exception for RM_ADDR" and "allow
announcing ID0 addr") each include a "Note that this patch depends on the
one mentioned above" line. This message does not have one.

This part of the message:

  "except for the initial ID0 entry, which is not counted."

describes a rule that is added earlier in this series, not existing
behaviour. Could a similar dependency note be added here for backporters?

>  	spin_unlock_bh(&msk->pm.lock);
>
>  	mptcp_userspace_pm_remove_addr_entry(msk, match);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e%40kernel.org
