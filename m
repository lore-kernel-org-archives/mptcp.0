Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089156;
	b=QPZOewiGxME0zuiqUWnTzioT15zszQPsqbXSs9R0XW1PJGVfOJwdULCCSuEqjhAO+mWC
	 Uy3Vplu9qKeDh2C6DtkEOHRYj7CmbxLZLwj9yKGV6mYHf4HcGZqOGzuIAER63wO6FjgFD
	 VONrscvsDGQhHIr4EV5ypuA8mjb0k7Pv1qnlPLZiwo5+pq6aqWPCuG07YvN0pjbp3vhvE
	 Tvdi+jsydp/K2y1a9jWYHKsRHq9w9AyT8RW6Tx9dRoODFk/S/iaX4jzjhdsaTU8numR8b
	 YrBUMT67D6lpH8OWa/I3RgdaVsKCZVWz9Y/REDs/6Q4mgt2EFa+gM/1xvCRv2/6KcmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089156;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=03I78A8WyGpLUg4J9x24zefGTQY+e04x8cplqX9PXV4=;
	b=s4pw02f4ta8k9krLDfAojC3x+BylLZEVWQZmuveLMsVK4+nedCoCxWVSa45DZGGBVuhj
	 0ATTtdTIE+pOSveA0Vrs8z26bqcOJap6sJgorCpaxaCOUWQhWXIFLW/Z9/aBPfNzGeE0O
	 riu1Ahpe9tocxAiK6QuLCgyHLIL656PDWII2cxe5SStJvQytpTMwYCoHvIbK0Q3pqL9pT
	 lw5hc3bC4MjwOX6WVAZkY8VUS3KFa5IBXDpPdR90AaeeCMEfoUFU/HO6c+dO1ju6fMEXv
	 EBJguJil4qjMSwpKzhuYEe0PIs8cWBj11W2ZPHH5YaIQ3GOucto5diJ37sBlLwtAsKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Si321cLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEAB606A338
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 05:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Si321cLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8508D1F000DE;
	Thu, 24 Dec 2026 05:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798089155;
	bh=03I78A8WyGpLUg4J9x24zefGTQY+e04x8cplqX9PXV4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Si321cLrYJzF4AxX4VUxHk9P9RpyGrpNMWG6bS1f9PodpOrYie8+TGoyjxf8IXGMd
	 dPnBgLtfOG0kI27COpohi7gZwaOzBERtFrclkpY5/M6BJdz7AO6lUcBnnQ+hi9hEeo
	 wwrlDWFHTw0BA8at9BnIHPOprQyyQPP17dnlOw12YSug2zYxquHyq6Y9sHqp+wGISF
	 Qqs/N2XniEx5xbAx0uPcGXoxGEpim7hGBJxzRmWGroMu4wQYYg3xl0Z33QQ7ifJXaH
	 d44RUR2v69onvGG0E+E9uzNqT+L7hzV9fEAtedEKqgkj0enz470qteI9JJ4qvSwM+E
	 rsLz2lroeQwQQ==
Subject: Re: [PATCH mptcp-net 11/13] mptcp: pm: bound extra_subflows admission
 on userspace PM
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, quanyeyang@proton.me, cuitao@kylinos.cn,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 05:12:35 +0000
Message-ID: <179808915510.3131.13322490692252777636@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-11-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-11-1869f51c504b@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, the second userspace PM increment of the u8
  extra_subflows counter is still unbounded.
- [Medium] The commit message lists corruption of mptcpi_subflows_total
  as a symptom being fixed, but the chosen limit still lets that field…
- [Low] The Fixes tag does not point to the commit that introduced the
  unbounded increment.

--

mptcp: pm: bound extra_subflows admission on userspace PM

This commit makes mptcp_pm_allow_new_subflow() refuse new MP_JOINs on
userspace PM sockets once the u8 extra_subflows counter has reached U8_MAX.
The goal is to stop the counter from wrapping back to 0, which triggers the
underflow guards on the next subflow close and corrupts the subflow count
reported to userspace.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629

> Fixes: e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflows underflow")

[Severity: Low]
This isn't a runtime problem, but does this Fixes: tag point to the commit
that introduced the unbounded increment?

e99c1ca89071 only changed the two decrement sites, in
mptcp_pm_subflow_check_next() and __mptcp_pm_close_subflow().

The unconditional increment in the userspace PM branch of
mptcp_pm_allow_new_subflow() in net/mptcp/pm.c appears to come from
77e4b94a3de6 ("mptcp: update userspace pm infos"):

-		return mptcp_userspace_pm_active(msk);
+	if (mptcp_pm_is_userspace(msk)) {
+		if (mptcp_userspace_pm_active(msk)) {
+			spin_lock_bh(&pm->lock);
+			pm->subflows++;
+			spin_unlock_bh(&pm->lock);
+			return true;

The field was later renamed to extra_subflows by c5273f6ca166.

The warning does depend on e99c1ca89071, but trees with only 77e4b94a3de6 can
also wrap the counter and report wrong subflow counts while more than 255
extra subflows are live.

Should the tag reference 77e4b94a3de6, alone or in addition to e99c1ca89071,
or could the commit message say why older kernels are excluded?

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index ba4de4a7fd2b7..3579c76909c8a 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -563,9 +563,11 @@ bool mptcp_pm_allow_new_subflow(struct mptcp_sock *msk)
>  	if (mptcp_pm_is_userspace(msk)) {
>  		if (mptcp_userspace_pm_active(msk)) {
>  			spin_lock_bh(&pm->lock);
> -			pm->extra_subflows++;
> +			ret = pm->extra_subflows < U8_MAX;

[Severity: Medium]
Can mptcpi_subflows_total still overflow with this limit?

The commit message lists corruption of mptcpi_subflows_total as one of the
symptoms, but this check in mptcp_pm_allow_new_subflow() lets extra_subflows
go from 254 to 255. The total is then computed with the initial subflow added
on top:

net/mptcp/sockopt.c:mptcp_diag_fill_info() {
	...
	info->mptcpi_subflows_total = info->mptcpi_extra_subflows +
		__mptcp_has_initial_subflow(msk);
	...
}

mptcpi_subflows_total is a __u8 in struct mptcp_info
(include/uapi/linux/mptcp.h).

If a peer keeps the initial subflow established and opens 255 MP_JOIN
subflows, 255 + 1 is truncated and MPTCP_INFO reports 0 total subflows while
256 are live.

This still seems to be the case at the end of the series, where the Netlink
creation path uses the same U8_MAX limit.

Would it work to cap both userspace PM paths at U8_MAX - 1, or to saturate the
sum in mptcp_diag_fill_info()?

> +			if (ret)
> +				pm->extra_subflows++;

[Severity: Medium]
The commit message says the counter "cannot wrap anymore". Is that the case at
this point in the series?

The other userspace PM increment of the same u8 counter is still unbounded:

net/mptcp/pm_userspace.c:mptcp_pm_nl_subflow_create_doit() {
	...
	spin_lock_bh(&msk->pm.lock);
	msk->pm.extra_subflows++;
	spin_unlock_bh(&msk->pm.lock);
	...
}

If extra_subflows is already at 255, one more MPTCP_PM_CMD_SUBFLOW_CREATE
wraps it to 0.

If the connect then fails, the error path warns immediately:

__mptcp_subflow_connect()
  mptcp_pm_close_subflow()
    __mptcp_pm_close_subflow()
      WARN_ON_ONCE(msk->pm.extra_subflows == 0)

Otherwise, the next subflow close hits the guard in
mptcp_pm_subflow_check_next():

	if (!WARN_ON_ONCE(pm->extra_subflows == 0))
		pm->extra_subflows--;

After the wrap, the new check in mptcp_pm_allow_new_subflow() also passes
again, so further MP_JOINs are accepted.

This is resolved later in the same series by "mptcp: pm: userspace: cap
extra_subflows on Netlink subflow creation", which adds the missing check and
returns -ENOSPC. The gap only exists between this commit and that one.

Could the commit message mention that the Netlink path is handled separately,
or could the two patches be ordered or combined so that the statement holds
here?

>  			spin_unlock_bh(&pm->lock);
> -			return true;
> +			return ret;
>  		}
>  		return false;
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b%40kernel.org
