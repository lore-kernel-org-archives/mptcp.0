Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797372;
	b=c9G0fNRf0bG6JF8WT6TUP/zY7w29tK+usJpcTQI1kn2nXnml5Z+sNkmZq6ayRMfzTBlx
	 +b/KyuifOH8wa5LbZvt43Ql5kFctCoZhHtLlHxQHJhBx9OQmkp1DOF+igDwarGjBqZivx
	 Exb8ws3EjzVQ2z0U73wWEwBCNn3qb6FoBpHVFWZFmW8gX4Vn/8hGqGY3uQjFeD/d8Uh7i
	 yIHYIx5Vm4tXs40Rm3lJsey+JrQ/AUxMKwBb4axwAXxwMctPQd2ShzUmx/X3YFSv0QJUB
	 3N1tGAJ3oRUfJqN6QZhtXOh9TqnwaC79nVIxGDUPxoYp684AoQR3YLorbNCPCQOgSLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797372;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GCoPVWCEy1T8tQYQLwgtvEPxG6bOZjiLF9knTK6GSO4=;
	b=sQwXiNRGzSF0McOqbFUKB2JM8OdZahr74M22hcPHiXzhbCLSNbvwM25VU1Ti8yy/0A7L
	 PuNvFZA8iT+ut7cj50TPScchwJqXnpdl+D5Vq3BCe+g4WKfQ7mCvOrBCdfjB6Sp58pbgH
	 ZuLk2TFeHySpjwKqdyqkftuOPAC5LS6nas4mxXku+ANr/nMx3K9v9OBVLuqhlzmtOlEci
	 yHhmMqW4CpD5VqjUJ48Z6KJoS8TfEpi9FgF7BvFDgj1Wr2jrZUhrKCLWS2mGSvSs6Jp1N
	 Iav1fHlrMBaDtvZLzisjBevL4IWltbal0EjL4JBgUvRTgKqluuFr5ApNYkz8aCKEJKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2D+gpEo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FCB606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 09:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2D+gpEo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AF261F000D8;
	Fri,  1 Jan 2027 09:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797371;
	bh=GCoPVWCEy1T8tQYQLwgtvEPxG6bOZjiLF9knTK6GSO4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=g2D+gpEo9fSV7XMQLH6R3ozubUjDnvrl8eG10CE9KxNTC8z6wFcmiDzSH4ePTH/0D
	 ebcfI45FR3PwN3aYqJIVpHrD9S+4ChaW0MGF/zOyExjvGAZaimz9CQBDnpX9AJLva4
	 SNA529WHAipOvs/cTJw8iQ6HD8RBJqVG11wDNEq2HN0kZ6YB1RXxZD4AwdyRjOj5Ib
	 K0oxRju0BEsretaSCCxG6xJqHcMqsZCqUbhnbN1iRSyD+yN+zN+Dvn/Zh3i7Oz6x4W
	 V54DWKTmwdG6luqtGI3npW0pDgLzh5TODd4YzxLOuntWhH+9qASQ8fCO0UtBsRONTD
	 E8oTVe3oF42pQ==
Subject: Re: [PATCH mptcp-next v9 11/13] selftests: mptcp: join: adapt to MPJ
 rejected earlier
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 01 Jan 2027 09:56:10 +0000
Message-ID: <179879737094.3131.10553137482507705246@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-11-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-11-1d4dd1835388@kernel.org>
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

- [Low] In syncookies_tests()
  (tools/testing/selftests/net/mptcp/mptcp_join.sh:3559-3566), the…
- [Low] In chk_join_nr()
  (tools/testing/selftests/net/mptcp/mptcp_join.sh:1713-1718), the new…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the subtest
  "userspace pm type prevents mp_prio" in userspace_tests()…

--

selftests: mptcp: join: adapt to MPJ rejected earlier

This commit adapts the subtests where the PM allows no additional subflows:
the MP_JOIN is now expected to be rejected when its SYN is received, and
tracked with the new MPJoinDisallowed counter. On older kernels without this
counter, chk_join_nr() still expects a rejection after the SYN+ACK. The
subtests where the limit of subflows is reached are left unmodified.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 8ba3b00bf1e4c..7928f0dd48f40 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -1612,6 +1614,13 @@ chk_join_nr()
>  		fail_test "got $count JOIN[s] syn rx expected $syn_nr"
>  	fi
>  
> +	# without this counter, the joins are rejected after the SYN+ACK
> +	if [ "${disallowed}" -gt 0 ] &&
> +	   [ -z "$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")" ]; then
> +		syn_rej=$((syn_rej + disallowed))
> +		syn_ack_nr=$((syn_ack_nr + disallowed))
> +	fi
> +
>  	with_cookie=$(ip netns exec $ns2 sysctl -n net.ipv4.tcp_syncookies)
>  	count=$(mptcp_lib_get_counter ${ns2} "MPTcpExtMPJoinSynAckRx")
>  	if [ -z "$count" ]; then

[Severity: Low]
Should the expectation for "subflows limited by server w cookies" also depend
on this counter? In syncookies_tests() in mptcp_join.sh, this subtest still
expects 1 SYN+ACK for 2 MP_JOIN SYNs:

	pm_nl_set_limits $ns1 0 1
	pm_nl_set_limits $ns2 0 2
	...
	join_syn_rej=1 \
		chk_join_nr 2 1 1

"mptcp: reject MP_JOIN earlier" removed the SYN-time limit check for SYN
cookies in subflow_check_req(). mptcp_subflows_allowed() in
net/mptcp/subflow.c only looks at whether the configured limit is non-zero,
not whether it is reached.

With a server limit of 1 and a fully established msk, both SYNs then get a
SYN+ACK, and the excess join is only rejected on the final ACK.

The subtest seems to pass only because of this tolerance in chk_join_nr(),
when tcp_syncookies is set to 2:

	# simult connections exceeding the limit with cookie enabled could go up to
	# synack validation as the conn limit can be enforced reliably only after
	# the subflow creation
	if [ "$with_cookie" != 2 ] || [ "$count" -le "$syn_ack_nr" ] || [ "$count" -gt "$syn_nr" ]; then

The comment describes the extra SYN+ACK as a possibility, while it is now the
normal case. A count of 1 is also still accepted on kernels exposing
MPJoinDisallowed, so would the subtest notice if the SYN-time limit check with
cookies came back?

The commit message also says:

> The subtests where the limit of subflows is reached are not modified:
> the additional joins are still rejected after the SYN+ACK.

Is "still" accurate for the subtest with cookies? There, the rejection moved
from the SYN to the final ACK. The reason for keeping the lower number, for
the older kernels, is only given in the v9 notes below the '---' line, which
are dropped when the patch is applied.

Could exactly 2 SYN+ACKs be expected when MPJoinDisallowed is available? If
not, could the comment and the commit message be updated?

> @@ -1701,6 +1710,13 @@ chk_join_nr()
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
>  	print_results "join Rx" ${rc}

[Severity: Low]
This isn't a functional bug, but does this check belong in this group? In
chk_join_nr() in mptcp_join.sh, it is added at the end of the checks
introduced by this comment:

	# Per-event MPTCP_RST_EMPTCP JOIN counters; default 0, gated on
	# availability.  Fixed namespaces: the *SynAck* one fires on the
	# client receiving the SYN/ACK, the others on the server.

For this event, subflow_check_req() in net/mptcp/subflow.c uses a different
reset reason:

	if (!mptcp_subflows_allowed(subflow_req->msk)) {
		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINDISALLOWED);
		subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
		return -EPERM;
	}

Could the check be moved next to the MPJoinRejected one, which also uses
MPTCP_RST_EPROHIBIT, or could the comment be adapted?

[ ... ]

> @@ -4116,8 +4132,8 @@ userspace_tests()
>  		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
>  		sflags=backup speed=slow \
>  			run_tests $ns1 $ns2 10.0.1.1
> -		join_syn_rej=1 \
> -			chk_join_nr 1 1 0
> +		join_disallowed=1 \
> +			chk_join_nr 1 0 0
>  		chk_prio_nr 0 0 0 0
>  	fi

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but can the
"userspace pm type prevents mp_prio" subtest in userspace_tests() in
mptcp_join.sh fail for the reason it names?

The only endpoint is 10.0.3.2 on ns2, and its join is expected to be rejected.
When sflags=backup later changes the flags of this endpoint,
mptcp_pm_mp_prio_send_ack() in net/mptcp/pm.c skips each subflow whose local
address doesn't match:

	mptcp_local_address((struct sock_common *)ssk, &local);
	if (!mptcp_addresses_equal(&local, addr, addr->port))
		continue;

Only the initial subflow exists, with another address, so the function returns
-EINVAL without sending an MP_PRIO. chk_prio_nr 0 0 0 0 then passes because
the join was rejected, whether or not the userspace PM type prevents MP_PRIO.

Would an endpoint using the address of the initial subflow cover the named
behaviour?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388%40kernel.org
