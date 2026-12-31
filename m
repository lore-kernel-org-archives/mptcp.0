Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714074;
	b=3aCnXEAvftaIJaOsDmPw2FDjqIw+5jrQfoP9dXClt2u/xJFWNuwsD5DAwpVPj55P5klU
	 FVif22W7HvwXRGfHaWIix6W6CHe936UUcILekJ/l/7r/FXkBMccGa3tAu3q7Vuk5Sbf2O
	 TuJqWIo1CBlcYXB2bcCAyTqNKnMz/qC5EXa9Mymju/Dh+bZZvnmJUUpT6OfZRZsjRQD1c
	 UhcBBJ/V/PNhHu6Uo2WWZTP7j/LnZOXcOgx5ZQaHGDwYmM4f654TJOm0zvzUgnNgYYlQT
	 gbOZYhM3KUhuiaJAXNN8VJahVm6qoZOPzA9mvsk26GazdyLedEz+D21BUbr2S1e9IVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714074;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xXI7lxUfnrqeOABLM+GyUXFUMM2qKfzVCv12EvSr0/w=;
	b=SeKKZbd9CcALkgpRatskScpCfpg/VjAAg4hiq4Up2xfJ7qvedQ+pWriciOrpiIGosCqe
	 WG3YXCvZPV1KFFYeH6Vj6lK4j0mUs2gpwywZKsneSmOK2yUJ340Fws7fA4aNakH9nxuQV
	 gXutkFnhaHCLmuTm2wWMq/wCTlrgk3cQM2UQ/PkUPHTZJ3D5MnStdj6W4rjsWwizncw1W
	 yfIDvihWqGof7ZijfsjOddK93qlJfHRFZT+HRtjOUy2HcJE7M1Dzfs9G6Elz3t3F8lvsA
	 LgYQZbbBJ6iCA6aIR1DPaAXRBv9ppb3iU9/5jPTU9BYK1Tz43yooGQAIYkAT1OAO9xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZzrTdu5/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4062606A31F;
	Thu, 31 Dec 2026 10:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzrTdu5/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C4DD1F000DA;
	Thu, 31 Dec 2026 10:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798714074;
	bh=xXI7lxUfnrqeOABLM+GyUXFUMM2qKfzVCv12EvSr0/w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZzrTdu5/rgEYXthSTDaXu3MPDs+46hFtZOKSmCryCt6kg0k7FQwksVy9zin92YzeR
	 6loeMmsuuNcSGOAbKHf4EgTDkYxNCdtc6ojn0slR8ZhiDrVN19+p+RMs7vh2WKhx+t
	 0wyhUfdV3WtSSV4L50yms+mY+Y/uAuc6FMw5AYTvftHF4Bi6E2zZwdwlESdFF+Jw8t
	 wh6mXM6mmsoJIGhTSmJ3D83vrvFhfTNzkgu8tmKemDcSgohzSXx9dPMtiGS7khogRF
	 guGScuGBcuIiry3+GCeQXYW3bcV6ytS3mHY11TS1DI/WchvewkIbcwhJisxErLK8Mz
	 VijnVWRYNkBMQ==
Message-ID: <46e45123-a45f-4418-8a03-efdaed7c5f10@kernel.org>
Date: Thu, 31 Dec 2026 11:47:42 +0100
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
Subject: Re: [PATCH bpf v3 1/2] bpf, lsm: fix bpf_setsockopt() on a half set
 up child in inet_csk_clone
Content-Language: fr
To: Stanislav Fomichev <sdf.kernel@gmail.com>,
 Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: bpf@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>,
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 Xu Kuohai <xukuohai@huawei.com>, Stanislav Fomichev <sdf@fomichev.me>,
 netdev@vger.kernel.org, mptcp@lists.linux.dev,
 linux-kselftest@vger.kernel.org
References: <20261130041156.295524-1-jiayuan.chen@linux.dev>
 <aw210V3gzbekQ0zu@devvm16445.scu0.facebook.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <aw210V3gzbekQ0zu@devvm16445.scu0.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Stan, Jiayuan,

(sorry for the delay, I missed your question)

On 30/11/2026 18:45, Stanislav Fomichev wrote:
> On 11/30, Jiayuan Chen wrote:
>> security_inet_csk_clone() is called at the end of inet_csk_clone_lock().
>> The child is locked, which is why the hook is in
>> bpf_lsm_locked_sockopt_hooks, but it is not set up yet. So
>> bpf_setsockopt() from a lsm_cgroup prog is wrong there for:
>>
>>  - SO_KEEPALIVE, TCP_KEEPIDLE: arm the keepalive timer before
>>    tcp_init_xmit_timers() sets it up.
>>  - IPV6_TCLASS: writes to the ipv6_pinfo of the listener.
>>  - TCP_CONGESTION: puts icsk->icsk_ca_ops, which the child holds no
>>    reference on.

(...)

>> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
>> index 00677fb3efcd..a0fd3ce812c8 100644
>> --- a/net/mptcp/subflow.c
>> +++ b/net/mptcp/subflow.c
>> @@ -1602,6 +1602,10 @@ static void subflow_write_space(struct sock *ssk)
>>  {
>>  	struct sock *sk = mptcp_subflow_ctx(ssk)->conn;
>>  
>> +	/* bpf_setsockopt() on a passive subflow that has no msk yet */
> 
> This one maybe reword to '/* bpf_setsockopt from security_inet_csk_clone */'?
> (unless MPTCP people have some ideas how to make it work properly)

@Stan: I don't have a better idea than this NULL check, and I think
nothing is lost by returning early here, e.g.

- SO_SNDBUF: the value is kept on the subflow, and the msk takes it into
  account later

- TCP_NOTSENT_LOWAT: sk_write_space() is only called to wake up writers,
  and there are none yet

Maybe setting "conn" before the LSM hook could help, but I don't think
it is a good idea: it looks complex and wouldn't fit well here.

(About the comment, I would keep the current one: a BPF CC can also
reach this check without the LSM hook according to the commit message, no?)


@Jiayuan: thank you for this fix! It looks like this NULL deref is a
different bug, reachable since v5.15 without the LSM hook. Can you
eventually fix it in a dedicated patch of this series, with only the
second Fixes tag, please?

That will also help the backports: this check can be applied as is,
while moving the LSM hook needs more work in the stable versions still
having DCCP and chtls.


BTW, and not for this series: from what I see in the code (not tested),
a BPF CC can also call bpf_tcp_send_ack() from set_state(), when it is
called by tcp_ca_openreq_child(). If yes, mptcp_established_options()
would then use the same NULL msk. But if I'm not mistaken, it doesn't
look safe with plain TCP either: rcv_mss is still 0, so
__tcp_select_window() would divide by 0 without window scaling, no?
Should this helper be refused at this stage?

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

