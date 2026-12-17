Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491553;
	b=faHc6Xas7hh5nUWye6B3gbTMhOP2qgTBfeRHypBz38V+xcua6BM1lX0Yoxis/aTY+sRa
	 HVGtv4eXwUfCwNCOLiJjPQuNRdiex0db1P+hOKgedzylqweaNIMQl7Nm3lnTTYKKU3EqZ
	 ZlcCwZ5ryXXWDmaa3ATdy9+9Cd2AokTn/OELrugX4KkPN7603lmc7hQMabKOHfSGEqFl4
	 6GVG1RIqQG+g3rNCyAnJ/YNutLogycNbI2UYBYB67M/LaRtznScBw/ko8wGo1Slv0uoIB
	 2QNvfOPJnFaiRJV4Q5gdp+u4jq6BbkerqX1x0ZCiOC8oktpU6kGC7WwEh27VXbiykuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491553;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9WRLpzrzY7AiP9O1P3p28gQMTC5+b1QvMXZ8vYAgBiQ=;
	b=Eto4Ok7wPFQj1QrhR2yT/JhImrysEiAMrH8z1e3jkB2LLe/BMjC35hwJ6+Fnt/eLXuRM
	 j+CNQ3czEELgk0r8Lsv0h1LbcOSmjCvNNO4gNYCk2A+g+C9to+i4vh6Fo2uB9XmpcDmQB
	 jo9jAr7qMe/4kKBsqJ4Ddgt9bpxfeP5XU7JGL0Zhf2msVkpbB4EqGGpqzDmbCUk1/2eKV
	 wYew7/wuAEkMOYfHZIfwUvc6xkAM5vPYG+UTDU9me1U5O2dPwvRZV4a3Cf8DBULiLDfj9
	 1Xy4zohxMJPNAUoC0T/7+21zAyp5iUpkGLPaoxMC2xzLwIE/WKsUxL/zzmU29NrMSPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYXWVVc5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8FC606A31D
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 07:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYXWVVc5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B7D11F01564;
	Thu, 17 Dec 2026 07:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491553;
	bh=9WRLpzrzY7AiP9O1P3p28gQMTC5+b1QvMXZ8vYAgBiQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KYXWVVc5yLkFi50gqCfiiQ7vFA8Z0pTwsYTEZR0CWcEKEczGaeWOIDNIsLzFbpAQ6
	 voO6FUkANvd7Gr7q0Lxr+ZJrIcEbxsvsf/CpFFAQAynWv6caeFtKY/XlnMej37K4gg
	 NUCRWhPh9EmYipQoGBKTn9WWPIYKPvnwxhTYaOf/i/Ac8nqv91Rus74j4A9wG8x2+1
	 LZDmF1mg7zETxR7vdsecRr9DY1izQrTWzonk5ngon2Rzu003uMOIcR6wS2jfgtHJf6
	 7/gDJLHUimW/8sh/RrbIxpo322YV3XjsTNnxlMQtE6uLEI0DsFnk6LUy/TFTNNlRlw
	 MxVAkxdd0LFNA==
Subject: Re: [PATCH mptcp-next v3 2/5] mptcp: reject MP_JOIN earlier
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Thu, 17 Dec 2026 07:12:32 +0000
Message-ID: <179749155266.3145.652666192537940620@kernel.org>
In-Reply-To: <20261215-mptcp-reset-mpj-early-v3-2-51bcb67cec7f@kernel.org>
References: <20261215-mptcp-reset-mpj-early-v3-2-51bcb67cec7f@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In tools/testing/selftests/net/mptcp/mptcp_join.sh,
  chk_join_nr() handles `join_disallowed` in a way that still passes…
- [Low] The comments this patch adds describe the new early check less
  precisely than the code behaves.

--

mptcp: reject MP_JOIN earlier

This patch moves the mptcp_can_accept_new_subflow() check into
subflow_token_join_request(). A SYN + MP_JOIN that cannot be accepted is
now reset before the SYN+ACK is sent, and is counted by a new
MPJoinDisallowed MIB counter. The mptcp_join.sh selftests are updated to
expect the new counter, and they still accept the late reject seen on
older kernels or when the early check loses a race.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 85695fe00cc38..e1048e96a234a 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c

[ ... ]

> @@ -126,12 +127,25 @@ static struct mptcp_sock *subflow_token_join_request(struct request_sock *req)
>  	msk = mptcp_token_get_sock(sock_net(req_to_sk(req)), subflow_req->token);
>  	if (!msk) {
>  		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINNOTOKEN);
> +		*reason = MPTCP_RST_EMPTCP;
> +		return NULL;
> +	}
> +
> +	/* Stop it early if the subflow cannot be accepted.
> +	 * This check is inherently racy, the consistency safeguard is given by
> +	 * the fallback check at finish_join time.
> +	 */
> +	if (!mptcp_can_accept_new_subflow(msk)) {
> +		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINDISALLOWED);

[Severity: Low]
Is this comment complete about what backs up the racy check?

The allow_subflows check in __mptcp_finish_join() does catch a fallback
that happens after this point. However, mptcp_can_accept_new_subflow()
also checks the PM limit, the userspace PM state and the fully
established state:

net/mptcp/subflow.c:mptcp_can_accept_new_subflow() {
	return mptcp_is_fully_established((void *)msk) &&
		((mptcp_pm_is_userspace(msk) &&
		  mptcp_userspace_pm_active(msk)) ||
		 READ_ONCE(msk->pm.accept_subflow));
}

For those conditions, the later safeguards are two other checks. One is
the recheck kept in subflow_syn_recv_sock(), which bumps
MPTCP_MIB_JOINREJECTED. The other is mptcp_pm_allow_new_subflow() in
mptcp_finish_join(). The selftest changes in this patch depend on the
subflow_syn_recv_sock() path when the race is lost.

Could the comment mention those checks as well?

The new counter in mib.h has a similar gap:

	MPTCP_MIB_MPJOINDISALLOWED,	/* RST JOIN early if disallowed: fallback/PM */

mptcp_is_fully_established() requires sk_state == TCP_ESTABLISHED and
msk->fully_established. So this counter also covers joins received
before the msk is fully established, and joins on an msk that is
closing.

The commit message names the not-yet-established case as a behaviour
change. Also, the existing MPTCP_MIB_MPJOINNOTESTABLISHED is commented
as "JOIN on not-fully-established msk".

Would it help to mention the not-established case in the mib.h comment,
so readers don't look for those joins under MPJoinNotEstablished?

Neither comment changes later in the series. The subflow.c one moves
into the split-out helper in "mptcp: subflow: split subflow_check_req()".

> +		*reason = MPTCP_RST_EPROHIBIT;
> +		sock_put((struct sock *)msk);
>  		return NULL;
>  	}

[ ... ]

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 4c045532f1370..1f75f1170a4de 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -1613,6 +1615,22 @@ chk_join_nr()
>  	fi
>  
>  	with_cookie=$(ip netns exec $ns2 sysctl -n net.ipv4.tcp_syncookies)
> +
> +	# The early reject is racy: if missed, the join is rejected after the
> +	# SYN+ACK, as on old kernels without this counter, except with cookies.
> +	if [ "${disallowed}" -gt 0 ]; then
> +		count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")
> +		if [ -z "${count}" ]; then
> +			syn_rej=$((syn_rej + disallowed))
> +			[ "${with_cookie}" = 2 ] ||
> +				syn_ack_nr=$((syn_ack_nr + disallowed))
> +		elif [ "${count}" -lt "${disallowed}" ]; then
> +			syn_rej=$((syn_rej + disallowed - count))
> +			syn_ack_nr=$((syn_ack_nr + disallowed - count))
> +			disallowed=${count}
> +		fi
> +	fi
> +

[ ... ]

> @@ -1701,6 +1719,13 @@ chk_join_nr()
>  		fail_test "got $count JOIN[s] no id found expected $no_id_found"
>  	fi
>  
> +	count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")
> +	if [ -n "$count" ] && [ "$count" != "$disallowed" ]; then
> +		rc=${KSFT_FAIL}
> +		print_check "join disallowed"
> +		fail_test "got $count JOIN[s] disallowed expected $disallowed"
> +	fi
> +

[Severity: Medium]
Can these tests pass even when the early reject never happens?

Suppose MPTcpExtMPJoinDisallowed exists but reads 0. The elif branch
earlier in chk_join_nr() restores the old expectations (SYN+ACK sent,
MPJoinRejected=1) and lowers disallowed to 0. The final check above then
compares 0 with 0 and passes.

The two-subflow cases need this tolerance because they can race:
"multiple subflows, limited by server" and "subflows limited by server
w cookies". The tolerance also applies to three single-join tests where
the server rejects every time:

  - "single subflow, limited by server": the ns1 limits are 0 0, so
    pm.accept_subflow is never true.
  - "userspace pm type rejects join" and "userspace pm type prevents
    mp_prio": ns1 uses the userspace PM with no daemon, so
    mptcp_userspace_pm_active() is false.

In those three tests, mptcp_can_accept_new_subflow() is already false at
SYN time. With this patch the counter should always be 1 there.

If the new check in subflow_token_join_request() were removed or broken,
the old late reject in subflow_syn_recv_sock() would still meet every
assertion, and all five converted tests would pass. Nothing requires
MPJoinDisallowed >= 1 on a kernel that exports the counter, and later
patches in the series don't change mptcp_join.sh.

Would it make sense to allow the racy fallback only through an explicit
opt-in used by the two-subflow cases? The single-subflow and userspace
PM cases could then require count == disallowed whenever the counter
exists.

>  	print_results "join Rx" ${rc}
>  
>  	join_syn_tx="${join_syn_tx:-${syn_nr}}" \

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f%40kernel.org
