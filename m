Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=189.12.113.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710458;
	b=ztlC7bnCLcv7KINQ1hjFhlO1YvFOSmK1Ml5SWY76SfN0tgIaKFDlrFaZl2/TgpEvZ40q
	 PildCWYznwfsowKgk7evuVTDpEUSHBYBASH0XAofpfzB6YHRCEGPECv9eFqh798U2FHBt
	 5ODekhIQOTY99n/ys82sH1yoA9ldYuodz+iCMP8483TPsYk9mnD+BHPs8MTHol/OOkUd1
	 7c2PkAzA5WbsyGqJKGVJ0V+OWD4NTKT+QfTqDr4KTpv/VVNZCC/Y93jxBgph698Q4p6Wm
	 dSPpbGnA8xJYejsAq3s4DFrh/C+oyhPJSlpvFdSjZ4lyBdyMAewNuqLHys3RAQB4D4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710458;
	h=DMARC-Filter:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=rwSbDDKimV1ruScKD2GKfE2Gz859yUKCbVENQ4vgn/E=;
	b=TSZ3BZhY9CKp/+T9nTaGrmauwOoM3mOq25tdV1CXNRktuCvMNt6MZ/Lfd2fPtKoiPv1h
	 0b5WXgRWp0rQW5zuGnzWQ/Yv0LdzxzswHxa9XjF3kJz46KLat9uQV+n15uuz+QFXtgUwK
	 ZrCLjTesmRsjj9C8D+H08QH8q05XI60MlycwFZMa5cyrP0glgm95w6TDOtIdEy+4yRTyn
	 bIqTdSoSUFajj4xPo8j4LdYSwi9r+yeVEQPKNX1y7k9qdNWwqWuiCQPwft8JEzfVvXZM2
	 oGaG5tcvziYGI04ptEAPKE/7KqYs4NF7EEj6ptp+vWjRsKQUoyVecNXjt+f+gPbw85Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=marliere.net;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=CLrTtqtu;
	arc=none smtp.remote-ip=189.12.113.213
Received: from mail.marliere.net (srv2254331.hstgr.cloud [189.12.113.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD784606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 09:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD784606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marliere.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=CLrTtqtu
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 731B6E37E6;
	Thu, 31 Dec 2026 09:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1798709844;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=rwSbDDKimV1ruScKD2GKfE2Gz859yUKCbVENQ4vgn/E=;
	b=CLrTtqtuKrdxTMe8HAzcoBU+SIryaeN3pQFAe3/HD3zejWQ5scGMbzOdS1T549zlVVQ5mE
	/0lfRmTWwTGu9T63grxGIlet72OroWmbDtvq8Pv9QUuZLdyr0GKoZj8KqyFY/OkOQ7AG2b
	Nu6SUw9cVwxF2pOJ0JHIXCkw+RR/wzJHDrynLgTvlgfdQoqx5LwXio2Y/Pf2TFoo+JV1dw
	LKF3mBRXlrKOqM3j+a2HBelxknMj9J5scINgaBHTrj3LQWYiZXKZ5booEWR6KdjxCG7bZj
	gVdG172j5bbt+lgKFc3elJeDo8/IyQ1C0RNrtIyNl8TIhGVZCzNPsYcwt91qAA==
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 06:37:15 -0300
Message-Id: <DNYTF75ZV2N9.1WHF318P0J83Z@marliere.net>
To: "Hangbin Liu" <hangbin.liu@linux.dev>,
 =?utf-8?b?UmljYXJkbyBCLiBNYXJsacOocmUgKFNVU0Up?= <ricardo@marliere.net>
From: =?utf-8?b?UmljYXJkbyBCLiBNYXJsacOocmUgKFNVU0Up?=
 <ricardo@marliere.net>
Subject: Re: [PATCH] selftests: mptcp: diag: Wait for all listeners
Cc: "Matthieu Baerts" <matttbe@kernel.org>, "Mat Martineau"
 <martineau@kernel.org>, "Geliang Tang" <geliang@kernel.org>, "David S.
 Miller" <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, "Simon Horman" <horms@kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, <netdev@vger.kernel.org>,
 <mptcp@lists.linux.dev>, <linux-kselftest@vger.kernel.org>
X-Mailer: aerc 0.22.0-54-g53c95c98ab7f
References: <20261230-selftests-net-mptcp-diag_listeners-v1-1-8d1c0549a848@marliere.net> <azWxb0DxK7ybjZzG@fedora>
In-Reply-To: <azWxb0DxK7ybjZzG@fedora>
X-Last-TLS-Session-Version: TLSv1.3

On Wed Dec 30, 2026 at 10:35 PM -03, Hangbin Liu wrote:
> Hi Ricardo,
> On Wed, Dec 30, 2026 at 05:18:21PM -0300, Ricardo B. Marli=C3=A8re (SUSE)=
 wrote:
>> The "many listener sockets" check starts 100 mptcp_connect servers in th=
e
>> background and only waits for the last port to listen before counting th=
e
>> listening sockets. The servers are independent processes, so the earlier
>> ones are not guaranteed to be listening when the last one is. On a loade=
d
>> or low-CPU machine, ss then reports fewer than 100 sockets and both "man=
y
>> listener sockets" subtests fail, e.g.:
>>=20
>>   31 many listener sockets - mptcp      [FAIL] expected 100 found 88
>>   32 many listener sockets - subflows   [FAIL] expected 100 found 98
>>=20
>> Commit f05d2283d111 ("selftests: mptcp: diag: avoid extra waiting")
>> replaced a wait for each port with this wait for the last one, since
>> listing all sockets once per port is slow enough on debug kernels for th=
e
>> listeners to reach their poll timeout.
>>=20
>> Instead, count the listening TCP sockets with one ss call every 100 ms
>> until all servers are listening, for at most 10 seconds.
>>=20
>> This was reproduced in a VM with a single vCPU and CPU load, with 2
>> failures in 10 runs. With the script and three busy loops pinned to a
>> single CPU, the old check failed 1 of 5 runs and the new one passed 15 o=
f
>> 15.
>>=20
>> Signed-off-by: Ricardo B. Marli=C3=A8re (SUSE) <ricardo@marliere.net>
>> ---
>>  tools/testing/selftests/net/mptcp/diag.sh | 14 +++++++++++++-
>>  1 file changed, 13 insertions(+), 1 deletion(-)
>>=20
>> diff --git a/tools/testing/selftests/net/mptcp/diag.sh b/tools/testing/s=
elftests/net/mptcp/diag.sh
>> index 27cbda68144e..f4773d4c5dfd 100755
>> --- a/tools/testing/selftests/net/mptcp/diag.sh
>> +++ b/tools/testing/selftests/net/mptcp/diag.sh
>> @@ -92,6 +92,18 @@ chk_listener_nr()
>>  	__chk_nr "ss -nlHtON $ns | wc -l" "$expected" "$msg - subflows"
>>  }
>> =20
>> +# The servers start in the background, wait until all of them are liste=
ning.
>> +wait_listener_nr()
>> +{
>> +	local expected=3D$1
>> +	local i
>> +
>> +	for i in $(seq 100); do
>> +		[ "$(ss -nlHtON $ns | wc -l)" -ge "$expected" ] && return
>> +		sleep 0.1
>> +	done
>> +}
>> +
>>  wait_msk_nr()
>>  {
>>  	local condition=3D"grep -c token:"
>> @@ -433,7 +445,7 @@ for I in $(seq 1 $NR_SERVERS); do
>>  	ip netns exec $ns ./mptcp_connect -p $((I + 20001)) \
>>  		-t ${timeout_poll} -l 0.0.0.0 >/dev/null 2>&1 &
>>  done
>> -mptcp_lib_wait_local_port_listen $ns $((NR_SERVERS + 20001))
>> +wait_listener_nr $NR_SERVERS
>> =20
>
> Does mptcp_lib_wait_local_port_listen $ns $((NR_CLIENTS + 10001))
> needs the same update?

Right! Thanks for that, will send v2

>
>>  chk_listener_nr $NR_SERVERS "many listener sockets"
>> =20
>>=20
>> ---
>> base-commit: a522a9955927556602df5ed2d8be68cd72531f16
>> change-id: 20261230-selftests-net-mptcp-diag_listeners-c147c63105da
>>=20
>> Best regards,
>> -- =20
>> Ricardo B. Marli=C3=A8re (SUSE) <ricardo@marliere.net>
>>=20


