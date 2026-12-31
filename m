Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798680963;
	b=ZyMGwR6Nqn+sX+C27Iwl4EJNL+NXaSY1cFXXn97DEjvxuBKiZyOPzcHT863zElgUxOg6
	 iB4JOPLhnUyzVe4pZaDlBgAzUEcW9EmSl+m013CfCA6B13PTIzAO31u8rwVzdtXPm9U10
	 kM9mAcTyn37E1eSURflsBKPTnKpepzzWMsiNPVfillsNC1aNGVFnmyVofLWbug6T1XJGE
	 QbXySIDkIbmhHW81cHQnLDXVeu8TGMWgJ93pv3pVH4MUgNjV9YrjAdXnu7CEXcro0GHUz
	 3gW6ioIVJpd86Xlyl6wsymfzhY+uT891EIzTmn2MrcCJlgr65KEzAugZfFKCX5/bwtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680963;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=s8YaErImm11+AXNq4YEY2oeQ+fZIIyJQaJBZD7VgZIo=;
	b=GWHaplOqCUUSwGqNE8WtaLYeWkS9NP6mnRKi3HjPt5FHSdYrHmlA7+vT1S1z+ncHQBni
	 +WEaB2WXwiCs8ib9eLv3pXj/d9ZsbXvcHMUY5UTeVELEPsNhwZ6ZpRx+nPVQT/CEsfsE7
	 TO7s8v203FlOHKhOFGiShWdw1EwYAaXUIy8V+Sacn4T43Iid0qHRru/0ndHmGo610YiEF
	 74W1zqFTxuCNtp5Sw/81McQY5g9fHI0ijcjsctI6TPN1v1sQeEA5D1sR1l9DxMzURZYXg
	 55k9RLnT2cVN19sxfBgYzKAHGXf+50XoLeVhovFD8mMKOwDm8M6DvlLt+SWgd6l+Mpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BNlZdv05;
	arc=none smtp.remote-ip=91.218.175.131
Received: from out-131.mta0.migadu.com (out-131.mta0.migadu.com [91.218.175.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB6B606A684
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 01:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB6B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BNlZdv05
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=F7oliltyEFfdymr/tgZUxptP12WVqzbtVMlWMa3QiM8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798680960; v=1; x=1799285760;
 b=BNlZdv05F63mbcfi6XaPBpqezaJhnS9ebVQ2mLHpfpmbBic9pd8f+DH//WP0E3fM1I3ywKGD
 PrWvcnO3AQ7/o+Q6QyCdZcxs5DMiyruC2XgkfAW0F9YQ/qElGhfINXGDdd+QdE7COdijtiy9DDj
 jBTOEXdVjDlTj3dXRVG8rZt0=
X-Envelope-To: mptcp@lists.linux.dev
Received: by mta10.migadu.com with ESMTPS id 863e3c042aa99e29;
	Thu, 31 Dec 2026 01:36:00 +0000
X-Mizu-Trace-ID: 863e3c042aa99e29
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 09:35:43 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Ricardo =?iso-8859-1?B?Qi4gTWFybGnocmUgKFNVU0Up?= <ricardo@marliere.net>
Cc: Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org, mptcp@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests: mptcp: diag: Wait for all listeners
Message-ID: <azWxb0DxK7ybjZzG@fedora>
References: <20261230-selftests-net-mptcp-diag_listeners-v1-1-8d1c0549a848@marliere.net>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261230-selftests-net-mptcp-diag_listeners-v1-1-8d1c0549a848@marliere.net>

Hi Ricardo,
On Wed, Dec 30, 2026 at 05:18:21PM -0300, Ricardo B. Marlière (SUSE) wrote:
> The "many listener sockets" check starts 100 mptcp_connect servers in the
> background and only waits for the last port to listen before counting the
> listening sockets. The servers are independent processes, so the earlier
> ones are not guaranteed to be listening when the last one is. On a loaded
> or low-CPU machine, ss then reports fewer than 100 sockets and both "many
> listener sockets" subtests fail, e.g.:
> 
>   31 many listener sockets - mptcp      [FAIL] expected 100 found 88
>   32 many listener sockets - subflows   [FAIL] expected 100 found 98
> 
> Commit f05d2283d111 ("selftests: mptcp: diag: avoid extra waiting")
> replaced a wait for each port with this wait for the last one, since
> listing all sockets once per port is slow enough on debug kernels for the
> listeners to reach their poll timeout.
> 
> Instead, count the listening TCP sockets with one ss call every 100 ms
> until all servers are listening, for at most 10 seconds.
> 
> This was reproduced in a VM with a single vCPU and CPU load, with 2
> failures in 10 runs. With the script and three busy loops pinned to a
> single CPU, the old check failed 1 of 5 runs and the new one passed 15 of
> 15.
> 
> Signed-off-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
> ---
>  tools/testing/selftests/net/mptcp/diag.sh | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/net/mptcp/diag.sh b/tools/testing/selftests/net/mptcp/diag.sh
> index 27cbda68144e..f4773d4c5dfd 100755
> --- a/tools/testing/selftests/net/mptcp/diag.sh
> +++ b/tools/testing/selftests/net/mptcp/diag.sh
> @@ -92,6 +92,18 @@ chk_listener_nr()
>  	__chk_nr "ss -nlHtON $ns | wc -l" "$expected" "$msg - subflows"
>  }
>  
> +# The servers start in the background, wait until all of them are listening.
> +wait_listener_nr()
> +{
> +	local expected=$1
> +	local i
> +
> +	for i in $(seq 100); do
> +		[ "$(ss -nlHtON $ns | wc -l)" -ge "$expected" ] && return
> +		sleep 0.1
> +	done
> +}
> +
>  wait_msk_nr()
>  {
>  	local condition="grep -c token:"
> @@ -433,7 +445,7 @@ for I in $(seq 1 $NR_SERVERS); do
>  	ip netns exec $ns ./mptcp_connect -p $((I + 20001)) \
>  		-t ${timeout_poll} -l 0.0.0.0 >/dev/null 2>&1 &
>  done
> -mptcp_lib_wait_local_port_listen $ns $((NR_SERVERS + 20001))
> +wait_listener_nr $NR_SERVERS
>  

Does mptcp_lib_wait_local_port_listen $ns $((NR_CLIENTS + 10001))
needs the same update?

>  chk_listener_nr $NR_SERVERS "many listener sockets"
>  
> 
> ---
> base-commit: a522a9955927556602df5ed2d8be68cd72531f16
> change-id: 20261230-selftests-net-mptcp-diag_listeners-c147c63105da
> 
> Best regards,
> --  
> Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
> 
